package com.spring.demo2.service;

import java.io.IOException;
import java.net.MalformedURLException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import jakarta.annotation.PostConstruct;

@Service
public class UploadService {

	private final Path uploadPath;

	public UploadService(@Value("${app.upload.dir:uploads}") String uploadDir) {
		this.uploadPath = Paths.get(uploadDir).toAbsolutePath().normalize();
	}

	@PostConstruct
	public void init() throws IOException {
		Files.createDirectories(uploadPath);
	}

	public String saveFile(MultipartFile file) throws IOException {
		if (file.isEmpty()) {
			throw new IOException("Empty file.");
		}

		String originalFileName = StringUtils.cleanPath(file.getOriginalFilename() == null ? "upload-file" : file.getOriginalFilename());
		if (originalFileName.contains("..")) {
			throw new IOException("Invalid file name.");
		}

		String saveFileName = getBaseName(originalFileName) + "_" + UUID.randomUUID().toString().substring(0, 4) + getExtension(originalFileName);
		Path targetPath = uploadPath.resolve(saveFileName).normalize();
		if (!targetPath.startsWith(uploadPath)) {
			throw new IOException("Invalid upload path.");
		}

		file.transferTo(targetPath);
		return saveFileName;
	}

	public int saveFiles(MultipartFile[] files) throws IOException {
		int uploadCount = 0;
		for (MultipartFile file : files) {
			if (file.isEmpty()) continue;
			saveFile(file);
			uploadCount++;
		}
		return uploadCount;
	}

	public List<String> getFileNames() throws IOException {
		init();
		try (var stream = Files.list(uploadPath)) {
			return stream
				.filter(Files::isRegularFile)
				.sorted(Comparator.comparing(path -> path.toFile().lastModified(), Comparator.reverseOrder()))
				.map(path -> path.getFileName().toString())
				.toList();
		}
	}

	public Resource getResource(String fileName) throws MalformedURLException {
		Path filePath = getFilePath(fileName);
		return new UrlResource(filePath.toUri());
	}

	public Path getFilePath(String fileName) {
		return uploadPath.resolve(fileName).normalize();
	}

	public boolean isReadableFile(String fileName) {
		Path filePath = getFilePath(fileName);
		return filePath.startsWith(uploadPath) && Files.exists(filePath) && Files.isRegularFile(filePath);
	}

	public int deleteFile(String fileName) {
		try {
			Path filePath = getFilePath(fileName);
			if (!filePath.startsWith(uploadPath)) {
				return 0;
			}
			return Files.deleteIfExists(filePath) ? 1 : 0;
		}
		catch (IOException e) {
			return 0;
		}
	}

	public int deleteFiles(String[] fileNames) {
		int deleteCount = 0;
		for (String fileName : fileNames) {
			deleteCount += deleteFile(fileName);
		}
		return deleteCount;
	}

	public boolean isAllowedExtension(String fileName) {
		String extension = getExtension(fileName).replace(".", "").toLowerCase();
		List<String> allowedExtensions = Arrays.asList("jpg", "jpeg", "gif", "png", "hwp", "zip", "ppt", "pptx", "pdf");
		return allowedExtensions.contains(extension);
	}

	private String getBaseName(String fileName) {
		int extensionIndex = fileName.lastIndexOf(".");
		if (extensionIndex == -1) {
			return fileName;
		}
		return fileName.substring(0, extensionIndex);
	}

	private String getExtension(String fileName) {
		int extensionIndex = fileName.lastIndexOf(".");
		if (extensionIndex == -1) {
			return "";
		}
		return fileName.substring(extensionIndex);
	}
}
