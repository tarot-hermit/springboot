package com.spring.demo2.controller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

import org.springframework.core.io.Resource;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.spring.demo2.service.UploadService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/upload")
public class UploadController {

	private final UploadService uploadService;

	public UploadController(UploadService uploadService) {
		this.uploadService = uploadService;
	}

	@GetMapping("/uploadForm")
	public String uploadFormGet() {
		return "upload/uploadForm";
	}

	@PostMapping("/uploadForm")
	public String uploadFormPost(RedirectAttributes rttr, @RequestParam("sFile") MultipartFile sFile) {
		try {
			String saveFileName = uploadService.saveFile(sFile);
			log.info("single upload saveFileName : {}", saveFileName);
			rttr.addFlashAttribute("message", "파일이 업로드 되었습니다.");
		}
		catch (IOException e) {
			rttr.addFlashAttribute("message", "파일 업로드 실패~~");
		}

		return "redirect:/upload/uploadForm";
	}

	@PostMapping({"/uploadMulti", "/multiUpload"})
	public String uploadMultiPost(RedirectAttributes rttr, @RequestParam("mFile") MultipartFile[] mFile) {
		try {
			int uploadCount = uploadService.saveFiles(mFile);
			rttr.addFlashAttribute("message", uploadCount + "개 파일이 업로드 되었습니다.");
		}
		catch (IOException e) {
			rttr.addFlashAttribute("message", "파일 업로드 실패~~");
		}

		return "redirect:/upload/uploadForm";
	}

	@GetMapping("/uploadList")
	public String uploadListGet(Model model) throws IOException {
		model.addAttribute("files", uploadService.getFileNames());
		return "upload/uploadList";
	}

	@GetMapping("/file")
	public ResponseEntity<Resource> uploadFileGet(@RequestParam("name") String name) throws IOException {
		if (!uploadService.isReadableFile(name)) {
			return ResponseEntity.notFound().build();
		}

		Path filePath = uploadService.getFilePath(name);
		Resource resource = uploadService.getResource(name);
		String contentType = Files.probeContentType(filePath);
		if (contentType == null) {
			contentType = MediaType.APPLICATION_OCTET_STREAM_VALUE;
		}

		return ResponseEntity.ok()
			.contentType(MediaType.parseMediaType(contentType))
			.body(resource);
	}

	@PostMapping("/fileDelete")
	@ResponseBody
	public String fileDeletePost(String file) {
		return String.valueOf(uploadService.deleteFile(file));
	}

	@PostMapping("/filesDelete")
	@ResponseBody
	public String filesDeletePost(@RequestParam("files") String[] files) {
		return String.valueOf(uploadService.deleteFiles(files));
	}
}
