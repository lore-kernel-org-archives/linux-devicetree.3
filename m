Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508033;
	b=tHbl3DUG28bTfrqrPFdgexkOgY4fXH2InmByirU/KKFtBFdmSI7nqSrOFxZ7ruPXGK5N
	 uic8vYkqREFSq5HkTQ2Q/3ryAYWN0SKMdUnKP8fJrQQQQ9V7oAgniirI9wJJr8e3Axm+A
	 JipNG8sTg7I+tlwBmPN082kSXMC7SC1VJNbexKVY105qGW4nrEoH54SE4SYsSVTNmV2QX
	 oOkpuHCqtk01ZwR5/teDLXL7KQaIUH3I1S883PidqTAsPAkB6Vffib7qxPqKMX+DNK5Cu
	 ++ouux6TgxaSpJaruGHtS1KiolIe+Zmc9ItllVPXzloiZBTmF0xF6qVxajjDMxyTncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2lektZOEBPD2bs2dkycxBANEzJYm3LfpGhB0sV67wcQ=;
	b=JDFbw9myRPowhPBUmLAzrxxUDrXS/8QKRiV3Bn2Lmg3zW4Kopvp6bzuSoTBlRfTKZ0DW
	 VsVYn4b5NFeJ3IJ0+Pl5cmK/REOxHnZArTIy56DmZpx1ogP5kNMzVTsd+8HL+vbvlKYu/
	 vdVxxIhCglu95wVDRZJb35+udC7XlOYT/WgipC9Xbv3N96kpjeLdrw27JK5bjZsR7XA9a
	 Fjc/dksxZcGgXtA2qY1GXEYuF307bR9EFm6FPCiVkEYTjhmG6jCmzj4I5jHyFoPtXdpBl
	 gxheGhOGHjITuE4WHXZg7BUcPnU9bJY9yATjlHdRCg7TtIFEYfJPHW4NXyY0rO3y1lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1Gn4PVk;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A963606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 22:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A963606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1Gn4PVk
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2475128a12.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 14:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508030; x=1797112830; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2lektZOEBPD2bs2dkycxBANEzJYm3LfpGhB0sV67wcQ=;
        b=r1Gn4PVkCHmx0zLa70E7P8fGj6LsRPkYORqTEPR2J8bDO/bZH0y55sKWG98pNRuhPw
         quZUOhrYyq7Ir/izEwrpOrOt5DptbywRZ6H3xeMl1YX10b4bc3m124GObiGNiFAwezim
         IzS7K5DhbuwXI782fWRmOUvWzGkRulBPKWzatoLPykLEnf7xAhbfpxJWLJi84gjPC5SD
         DEwcetFOh8/qlQjMCa2MzaVpjiC3QDoX5IJGbU+oCK9knRjYZ1Lt3mC9UQGlc57GZDng
         w+52q06CjLQ8WeG81MQ67rlo5s5RQHOykcA5Lwg+O14F7BvnQ8Pps+mRKDrLYoswm5Jj
         pwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508030; x=1797112830;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2lektZOEBPD2bs2dkycxBANEzJYm3LfpGhB0sV67wcQ=;
        b=aR38he0MhRyjiGi9/pb+Pv8i1EqRSMCOQB400p3tYin3BbZYsvGWHSB0Ua49cdjoL6
         yQ4Ppr3etlkIQr1UKz4MtybPJU8qpfTRKqXKgnnS7P+ltndIfKsLj2K0byvB9k0z2FY9
         7zrBkpnGiXNGiWReDw/MryybT4ZVjHmefhgG/Gj4ZkQfSC3svykD9h2JvzuPcL7UA823
         D8WUlNVepUEiYPKoNpdAC90kyNvfisRujMN0u1mo5vTdvN3hiYN3RD3Uss+MS8QDPAcS
         nBIDduUfrpHdrZlfIvS/ocUcy4ds5N7LENm5slRyLrmf2tRhMd0RgStVb4p/lbOGVaSZ
         qdEg==
X-Forwarded-Encrypted: i=1; AL+hErGwl/ok44wMhYBfXT1NKZMkk6VsRTEe+TLFzd50fnYXJ5e3cjrCCP7ehZCoSJKQuXSWcO72rEUPt/pK@vger.kernel.org
X-Gm-Message-State: AB4q+uECm5oOxa5FDqgJNqtRIvwUx4+PS00+Rd1y8VFmU2V0RTAXRUAG
	VgvdG+lXNb+X8D5xWADik9a+5r5Yk6CANOfLf/cUugCqWHNJUoBiDzxj
X-Gm-Gg: AZFdTZelT7nvokVr3CW5issKn/b8lG4kmsMSDPkQ43+8OJ3bQAVvlktuVwhEGWgvOFD
	SnSJgtq/I/+iHTWjSrGybsqzIWvR1rvZDJQuDFadQHGEWJAJnfXM0DYHH0m0R/nBC/kDyCJKTfp
	EDd0amwa1mxXWLnHItRcZT9DgEdFKcl4QVgPN2VqMCxUhN0KBk829sJ0THCYmhA4qxTRUGvGTX/
	kwaf4ezN36+miB35oEUQjUHzf7LC6dD9NfPMQ6yS28mQgvUxW3GlkFi3Vm761I6nZXqVClBo5mn
	eRhMPBqv8rIIiW/57f4/nhuY2XzZhWIpyhTUc7iHCiBxzrOtw3p6siM00HHax8HheMMEG9s5G/4
	5h0iVJmBXMJZmo2bH7RExfn3wJdPnXkyiLAc/jBY/cyoqvJXtpidp1k/d9N1ZufHLyDdK6XW89G
	myu8V5RxWzwlxTp8CrbFRSM5p2k/T0xlkz/wYSOhtTlWb1au/WSDJwjK7T6uRSNMCqs6nYQninr
	lzu0v5h7qDrU8Df/gK/KgdKGH3Xs6f5xrEXLmBG8nh8n1Qmw8ZcAPR8XK5huCCX3LBvz4cHDOYp
	JYbGL6uwKk4clpcf9SFIYwMon71XFOc3E8xlWxfHlNk=
X-Received: by 2002:a05:6402:2411:b0:6b5:9731:90fa with SMTP id 4fb4d7f45d1cf-6bcc04e400amr3434322a12.6.1796508030457;
        Sat, 05 Dec 2026 14:00:30 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm2173842a12.6.2026.12.05.14.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:00:30 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Sun, 06 Dec 2026 00:00:23 +0200
Subject: [PATCH] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRtIgk3Rq4iLGH/rCEnKTFuE0
 rsbdfX4Nm8jhTCUzt1GgpWVa2lwh47SM5YRhu/N5K0PztveaB6cb4lZlzIaQa4zJqlJjYt2OIX
 UW4QjtcEkePD7N79c/9bl9kKav0fa9w+YGsA0fgAAAA==
X-Change-ID: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Enable ADSP, IPA, MPSS remoteproc nodes for Samsung Galaxy A52 and
A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
List firmware files needed for ADSP, MPSS, IPA firmwares, as well as
reserved memory in the common tree, and enable remoteprocs and Venus
video decoder in Samsung Galaxy A52 and A72.

These devices also include a compute DSP, however, it is not yet
supported in SC7180 (and therefore SM7125) upstream. Once support is
added, CDSP can be enabled.

Hexagonrpcd functionality requires "qcom,non-secure-domain" property
defined for ADSP fastrpc channel, it is currently missing in SC7180.
Other than that, all remoteprocs launch successfully.
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 22 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 22 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 ++++++++
 3 files changed, 52 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..bf25cc15c050 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/Samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/Samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/Samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/Samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..050a9b608e91 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/Samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/Samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/Samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/Samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..d432a49d44ea 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -379,6 +379,10 @@ &dispcc {
 	status = "disabled";
 };
 
+&ipa {
+	memory-region = <&ipa_fw_mem>;
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";
@@ -421,6 +425,10 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

