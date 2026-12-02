Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194673;
	b=NdrSruRkmF3nTknlowig9JV7Hf/TH5tLTtsEBJxPNAmIukpfeo9M5XLooIHzUsM5WVpv
	 ZmGpNtCJBfEeHaeejJhH0FYtjeKGcWzVIGkYA1J79U83SsxZFni5R/9lRDOuzgp1nTLOD
	 crJdG+OysdmZ1NJFaIcJcQMQdJ5GfbD3CQLGcs6lcEICajoTOLdK7O0r4KdLerOoBVVv0
	 t0HP8zguaDJUXMdF4slwTdL5ekDOcDKTiHcvOht8nrfqFPz7C48eOCh181gkzkVJUd/iZ
	 ez88F0FX/988EsITkskN1b1leyic/PvtBKcuQ75z2Alkm3fZcrR5HlI3D9tqEXzOcMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j1O2CaPJzO/YWmCJFqliBJtMmiWFlci2tj3RM14Kdq4=;
	b=w4bmCpMp4qsqu/y0Vm/Jrdi4dlRh3rsJV7NsTmcFSdstKaxYkQw7Ry//cjEztHOdQ2Ya
	 h4U3LC8VtSIpap2YN8bcodeuvgyM0WLeILC27pIXEvCNYgvubhLhMT0JCJsP97k5duNii
	 QEEbPw7lDBtwueo+94wyINu/HFEpWtoS2pynNNpzTFOTCBTEeG0Yb25R4mBlrgixt/IL7
	 xnu/5uXy/86pOrcYVCadnU0o/RQZy9rKGN8ckPMs9LHgg++y8O16QBYJ59jQywT4yDACJ
	 uD/qXYQg4g0ZLs39A0mrdSEnTepBpYUWyebjTyHxAVDNP3uLq6wL3Xbk++KbaTLFojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="g/VH31MI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5JCdwH2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743E7606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 06:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g/VH31MI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5JCdwH2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAmR2383076
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 06:57:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j1O2CaPJzO/YWmCJFqliBJ
	tMmiWFlci2tj3RM14Kdq4=; b=g/VH31MI5UI9yaupY/GMK15wz1MvPJzUow9KrA
	bDP/TS44qzen0SC7tpXjeXb64dGdaMuSCvGiUF73rJYT96Frnus5fJ0DYwEI74Md
	j6XpYGo5f2xaRfI1LlRPOjf+Wa6qb1wNiTh/PhbnAX9YH/B8Fx5C1kXNDoyfUD4V
	9iZUtHNvPEpZSEyTIzWXW09/VajbOXZkf34+ixnvUnDi8v3rWPRO5EitTJD4ltUC
	JY4kKEZRwbBnbqJg8IcifUn6YKiZjCau5YO0Ja/RvmueFeBzfVh5lFekSYSSHk4O
	XycpdIMjtf11WPoVHxOHJ0y457nFoPgj+pUhL35Rk+a55/aA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9hy77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:57:52 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso8583930c88.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 22:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796194672; x=1796799472; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j1O2CaPJzO/YWmCJFqliBJtMmiWFlci2tj3RM14Kdq4=;
        b=f5JCdwH28MZyQ8QL9mcXo+sBLr4z+urdS1qmeY+kYwZ0CgvaMeAV9+LVMo2g2eTIRf
         gQ66CGQB4GdxdR6yuxOAv2G2hLcvC1CijlIHFcB4zy2UJBIgL8pD7BP7Kl+LpCfRMYfu
         SLdI6yz+c1rPDZ++QZk8/dmmff1gp5/4q9EnZAMb5k78AM5gHWLfhO3OXR29GwVbzYHZ
         fd3fkUHBbDQXV6t28bqdYBunZSWUZPEp3YJlagQ6TG3WO+J0FpEV/C2wWchbWFO0JXnM
         6Hrbe6E8Pl7uan6cDzKAo5I+5EIOjugQho+88CT74RO9RlUMzUvDCvGNLG/2nuHVOjQ1
         Hyxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194672; x=1796799472;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j1O2CaPJzO/YWmCJFqliBJtMmiWFlci2tj3RM14Kdq4=;
        b=BnG00LR5Cm127gDYC0RU7Xcv6iVXxhMtSYvs90a2absuxR/x6F3TuGW30j8m7rG/hD
         QJrfWTorfwqCeOQMswZQRm7O1rwPGA/sQ6wMM/B71b/skHsAZNljYu/OOjnLNg4ry5sE
         oOEQ2BlZSQCF/UIffSP8BBKMVjZ2rNmMHZMTgX/nFDLzxSiR9ejfV6XfyDlbUZsnQGL9
         kCtdzCCun385Kti9e0iLE7x0deVd8bsXMNKaf9kKzTEZ7k2U8Kgiyyipq3f//fQbbc3t
         5zm0PzlXGlBer9iB2oaZ6CNkb7J7HUAXGIfMlxXZIV7JY5xXHdeeXSmhgULo9IF2IHZb
         Ayrw==
X-Forwarded-Encrypted: i=1; AL+hErHdnq8uo1yH91DlkqSBNUZnqBvIXzCETTj0hHGPM68scCNayPgqsanRPSz3qiP1qVlUKWMdoOoJQ9zP@vger.kernel.org
X-Gm-Message-State: APuU4Z80aVSlZwlohpMD9SAHFqTIBa2yBF9piMTRwHTCjlaVlyD51S1Y
	CTXSOJNnlh6Bi47VyVIpMiENL/Oa5BTDxlM+opRn4905wf0poRNrduWH0yVw4ZRgWO9je8QdJ4V
	eXQbm5Qb3YDPW8BcntoFqEYeyzV1RO4cvosfVTmUQVJv3uMJRfuANIHQLEsLoBJwB
X-Gm-Gg: AZFdTZc2ILarTL2ucrlrWm1QivOvvFU4i87wIW55emhQdfh6zAyMLwSj2/q05IhYoRp
	p5z6Jv7hZUK5dGLaS3d35M20YLemeY8ZuA8XDX8DbM/MxYobFlXpoD2vqUIe+kUClENkrKDXvRG
	xZX4rniSpOg+Wv+g4XQklj+KpiXWKBoH8glL5wHH6R3DEMHzjIsJrynHBrwYxNRMeXjW/IhWrdR
	MO7bnpneMB1qXuL5J6gwI+pDp+J3inhTypVQu2jlRVK/CY468oSzz/nP0sbGltIilrCqg/Vwgfe
	AI+laPaAlcstAhaW34dylHWKHarGMuzv9/9WKBcDx86wavSeVwe2mVb4Yd01aFFPhboWGtNMjnG
	0MNf7AcLTl6bqyEdkEMO9U4CuXb3MnCRxzW43ARkRtCQyjCYCu/nXXZyyNT1FBGtEXFfGNUJG23
	7poG4wZDqG
X-Received: by 2002:a05:701b:2901:b0:1b2:529c:5b6c with SMTP id a92af1059eb24-1b563e5cbafmr36350568c88.14.1796194671996;
        Tue, 01 Dec 2026 22:57:51 -0800 (PST)
X-Received: by 2002:a05:701b:2901:b0:1b2:529c:5b6c with SMTP id a92af1059eb24-1b563e5cbafmr36350537c88.14.1796194671377;
        Tue, 01 Dec 2026 22:57:51 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm87788739c88.15.2026.12.01.22.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:57:51 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:27:44 +0530
Subject: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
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
Message-Id: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGfBD2sC/yWM0QpAQBBFf0XzbIsl5FckLQajLO0i2fbfDV5un
 VvnOLBoCC2UgQODJ1laNUMcBtBNSo8oqGcGGcks5hHLqm/VKDTNQJcY0lbmuSySLE2Anc0g31+
 vqn+2Rztjt78R8P4Br2ezU3EAAAA=
X-Change-ID: 20261202-monza_aer_fix-f4b277283643
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796194667; l=1224;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=6y1i7fcvSSd0sxcaW64QCa5yoOtBrOrIINsCFRyrJrU=;
 b=6oMpwONyPyTvDFlNdH7TYnoWwH5YlsgARuEw5Md6Q//lshNRLmAyVSzo36zGxEIiuQMfp5OR4
 JvxiH/2ToR/CIGnrcpwmXcSbzG09sZMZljJcI3wtfadbMMp8Ggs23af
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fc170 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNyBTYWx0ZWRfX1/Z2woM0Gg+J
 JbvfwXDV5fnwCw+P4WHlWcE9L6+7pH0H//zY+BT96oRx3MEc7cvVHKw0TEEPoxgx5Xaz4u2D97H
 dqn+Sqxqqx8dxRrBuMkdAyOepvkhANs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNyBTYWx0ZWRfXyZMG8kyEr/H9
 ol4UKCl6fe9A5MRHRg30UOZX9J6jwBkd289blGguPIYF+17RymRCAvjxaeibfD4PPA35yXGguGs
 yr/XbFfMxdBZxP0kx0J+vNln8zXc5+aXD/cleNvmysOzxyFcB4ASuLPJQbDZDFKmBcPVKTARrCg
 XMZ7U7K5PN3in3TZqhGgiz1GhFjYwNV19hvuCIO+WNaY9AZmPyiqt+nkaRWpisJYP+QAC12hCwJ
 dp98paUdlIlCSgBZDCR8dl0CBm7u/lITcQ7h5mPgpYALT0VOIZQ5d9TgEE6CGMiQ8JHPWKWjouq
 L3VMSuSa2439Dl980T0imtOc3KJauZPP3xvCech9oFtgHjTEEgnFmgi5x5x/gSdEti4xqzyKk52
 WTBe72ZpcLk7x34Mfr7APrAlu6cslv1evVLsV/+fMAdoRpKLng8x2+iZPwaqb+AKneRj4kyoYa2
 SbJZnSMthAPX07swSLg==
X-Proofpoint-ORIG-GUID: qrIp-1TmnYhSUNlnW9Ht86RYYjpN_UpC
X-Proofpoint-GUID: qrIp-1TmnYhSUNlnW9Ht86RYYjpN_UpC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020027

The link between the PCIe switch downstream port and the USB controller
behind it reports a large number of correctable AER errors when ASPM L0s
is enabled. With L0s disabled on this link, no errors are seen.

Add the aspm-no-l0s property to the switch downstream port node so that
the PCI core doesn't enable L0s for this link.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 940a03732eef..611e3c226d83 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -549,6 +549,9 @@ pcie@2,0 {
 			ranges;
 			reg = <0x021000 0x00 0x00 0x00 0x00>;
 
+			/* L0s on the switch DSP <-> USB link causes AERs */
+			aspm-no-l0s;
+
 			usb@0 {
 				compatible = "pci104c,8241";
 				reg = <0 0 0 0 0>;

---
base-commit: 0469eb7b78d21290b6f031881e69a9179e810d73
change-id: 20261202-monza_aer_fix-f4b277283643

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

