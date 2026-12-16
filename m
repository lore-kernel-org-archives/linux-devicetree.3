Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429911;
	b=XWUm6ZH2X/g8eVXH29OQ/3sSwfjygAViPRD2OJAoDPtdD/9q3wbRC23RQZfdwquBL0z7
	 R8wC2fsooP79TzHSuvwLxtP5S5SFM0/lQ08DsCx2G1pnz1mMYAyucGNLPuUC2LSyWC4E5
	 ETm9CqHPD/sjyijtIdsStHpgKcrDYkIUtfeR6KkVB4Xlx+8sDnUcLKOv4yYrgmrMqDVHS
	 7POwiRAV64a5fK0KdVLRFXKo0W5DXYmYKDA5RH40CBKJ6SCybgnS7Mobd3T580JRZUC2e
	 52EiBwzTftoiII015PVRSaU3/bb/IJJrJA7NJrbEDt2fawa1FDIeVkyxrL5QnBqxukA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429911;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date:X-OQ-MSGID;
	bh=egjEcorsmbvf0NMBlCXtTu/zSXBmymAda5uEMyI3f2U=;
	b=hZnBFg7rPkw8O0x0Xru1fTwmCpQ1AokSlzzi3pBHz5EFfLJmZ2zvqQQ5Uu5XW96eqOxp
	 PzBQ6oKlUugDeo7qPZK6PacAgStquHWwxWvuJVtpgWSGbpUCVLSp5WEqgwurx7O5JcfW4
	 VQiBS9GWPag4IxjKYu8vszxpwZQcOZMqrxJQwDXwsyT143HCBmZPOQ+fDIzcnXPQVJoCz
	 bjMNWsfHtE/NjRroHXQFigUagod+YAi84E6Y8v+EgebpGAP7nb7ic9FX9DJCNxjewCSWy
	 oI0XJmBKI7k99Y/RQKSxJcKRtbl4TYvomGgTSsMPRilJtW6RtH14SuS+2drYx/GgCuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="iW+/sNDe";
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23164606A320;
	Wed, 16 Dec 2026 14:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23164606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iW+/sNDe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797429905; bh=egjEcorsmbvf0NMBlCXtTu/zSXBmymAda5uEMyI3f2U=;
	h=From:To:Cc:Subject:Date;
	b=iW+/sNDeIjLeT2DPS6ToLwTPUmGAKs0yp70NTxlfl41ixKywOS8YzQ2ob7TmTRhJH
	 r3HCsvnM1Zwd7zJfZZBCI0m3S1QOCaXEI7MZDTElV7DDyuL4yeG/p8847+e7ESq335
	 dT+zOuqnJJbg6umk8RJm7/HJb0MiQ/GiUZQZpuqw=
Received: from localhost ([120.253.195.162])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 141B4601; Wed, 16 Dec 2026 22:05:01 +0800
X-QQ-mid: xmsmtpt1797429901tn2y7f0qy
Message-ID: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
X-QQ-XMAILINFO: OYTBn1rNHH7tC85YXOEQAJd4nWKp1h83wLfl5pFyU2gKtjExomXbxd9TnLDtuh
	 YsoAEJYGXBNn0e5V9Bsd+i9HYEzKSmQXLxW2JLvilje2kRBtfWMDcPJ272IBlxzk4eMUcaOb9ggB
	 1y8hncBMe6W9DW1RjOcPKuZvhPJ0CGq2tBY7vQuAYBSwrXiF9A2nhbq+oRXQRxdoL3yB7Kfh1Wh0
	 TJR+TAjyfZ1T8oWwVgvV/Xn3sVtF/2bC7ffw8/uCr2XdEGk30iwLFgQI6NzC1jYoIHgfTEy6P3ha
	 2JLuzfXX25vooxBPDgqsXl8mFYFL+YptH/d/PB0VCMRahX6BseuluukoYK++16rC90yGRuYntW2U
	 Z/WL1Gg9Ybx8JFy/oTpe5YfsFLe57UNyOeAlFGXAsW8hwmbjfVLV/wOQc1lVQbhhSMio7W9d2X+D
	 AfXfHXbfuDTzu9zUHFiyFtZgZDU9zy5bj5j/L4rdj4OMEz3PPIs+TeUmqmrXDWW8lv64Lm9BjiYP
	 OY53g3BBuJYRh57JSn8u2ZXYFdmVY29QMxL2MTnMZxu6oK9F/dzQfpgHSCDgMUaJNgTuFfE3f+hM
	 IWeoPIqvgKlAWyvf4/FsGN9CHFJTwOvecv2248Z6xSD9HseLwgRl8YP6PqgIwYVZodaNCCud086l
	 ZSDOwFOLXwIC9M7H53kjDCbfVGJJdae7z1bqnsOYMBQvQoMRod+PJ8kR3cDIXevTAZlmsfVX0PVi
	 YytLd93jbn90hHvTo+fbOkTM1pKOr77an88ITKCvNwoeUbHhZiPcGwQpLdQX3Qz1eVIZaEPQaFs/
	 Ckt93s9DqfPCMi4wtTYWkXBiOMzy1IWQ3GokNfJ/SQIcNSGThvUht/uvEIlRegYBmQinXAhQ1Pzb
	 D+PRVzGrfytPGk4SK1zo+8fx0bWj1eb4ASnm4Lr6/vEt5orJActp4EZCrKhbVEsyuPWOItVmgxNL
	 E4Ex0gapQ18DFqtz2XHD7A4cbegTypecBUai6AWrydTukhQpQUgqcHFD226bxma1ln1m51B6lhbd
	 UIBbGgjHsBT8SLiqult8Bklf0I9Vvdmfbsi2mpBBp2qeJVNRuCRz4Y/8Xp6l0527eSlWDbOaZSrf
	 U/NVpXWL/8p7rCzPE=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Mingxuan Guo <gmx472@qq.com>
To: Bjorn Andersson <andersson@kernel.org>,
    Konrad Dybcio <konradybcio@kernel.org>,
    Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
    Krzysztof Kozlowski <krzk+dt@kernel.org>,
    Conor Dooley <conor+dt@kernel.org>,
    linux-arm-msm@vger.kernel.org,
    devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm8450: describe the CDSP path to DDR
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 16 Dec 2026 22:05:01 +0800
X-OQ-MSGID: <1cc752ddb5ae8e25a16aa00ba3a58744@qq.com>

The CDSP needs a path through the compute NoC to DDR during boot.
On the Xiaomi Pad 6 Pro (SM8475), firmware authentication succeeds
but the remote processor does not signal ready. The wait times out
with -ETIMEDOUT when no other consumer keeps the path active.

The SM8550 device tree already describes the same CDSP-to-DDR path.

Describe the path from MASTER_CDSP_PROC to SLAVE_EBI1 so the Q6v5
driver can vote for bandwidth while preparing the CDSP and release
the vote at handover or on failure.

Signed-off-by: Mingxuan Guo <gmx472@qq.com>
---
On the Xiaomi Pad 6 Pro running 7.4-rc7, adding this path alone
fixed CDSP startup. FastRPC capability queries succeeded and the
CDSP bandwidth votes returned to zero after handover.

The SM8450 HDK, QRD, Samsung r0q, Sony pdx223 and Sony pdx224 DTBs
all built and passed validation against qcom,sm8350-pas.

 arch/arm64/boot/dts/qcom/sm8450.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450.dtsi b/arch/arm64/boot/dts/qcom/sm8450.dtsi
index 05417cb..8ef86ce 100644
--- a/arch/arm64/boot/dts/qcom/sm8450.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8450.dtsi
@@ -3074,6 +3074,9 @@
 					<&rpmhpd RPMHPD_MXC>;
 			power-domain-names = "cx", "mxc";
 
+			interconnects = <&nsp_noc MASTER_CDSP_PROC QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+
 			memory-region = <&cdsp_mem>;
 
 			qcom,qmp = <&aoss_qmp>;

