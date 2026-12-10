Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900082;
	b=XPAhnz2EZFAbTdrq8g0QaJDgptkB4vcOxaamARoDvZPISvlzCTBl4EwqytPbWbpBHsq7
	 kxbBVsFdU8w+YEw0ZjZ/YlEHGEiysbuqD5yQyessTxLjSYcdJV1wnID4hnj/wEvuRpZkJ
	 Lts0yHYL9MKnoKDjtbsUMJzxpv/93MkD5PQKdbKrP2ygMT+5nY1x0vcDau2qmcHq+4+84
	 pLnXRH/AcAxXjaMBOuPmeU1cvgZgJ1M3Fkr2KLaBS1n59RWIVgLq30xQsxIWNyEIC+DIb
	 YdxMCIWSrih53KWlwMr77zd+6kQlj/HHJBIzkZRSAL+S2WZGQTIHObeF2K7U5pD3znw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
	b=Bl22uaJrcGM9k8BQ9F73cg0usKxPq+mtp+LxR73SVX3v2BNwA15IH/Mt3rNcMoStZ1FY
	 CnvfEG9CF4HUyPR/MMXTcxnQKaCWlbU914mmq+FgHV8biiJH5kM/WWkwJgwzxLbrKra02
	 gc0iMm6QAywX0wzEFV6RcrQdS8I5zQmGsc9ibLCERTfyTOl1Zu7WQyW3AUs+o3Saw27Hd
	 xUXy7ikVtiuj/r9xLthCWuA9571lbWslWvrnIvjL0YDAr+WRxKTzbWh6noaN5Am1hAuF9
	 LU0oCfZw6xXqMXNwi+nCwCdxJrElLfltd+ekZvi8nxzc8Kyr2kG23AJuY/LCgPD8/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCFOWo0+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTUslYN+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2FE606A331
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2FE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCFOWo0+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTUslYN+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6SB0s3135541
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8g
	iPjjChIU=; b=bCFOWo0+cjx6PL9d76lgO2jhT3TgTtNUpgsx9BNbe2R7J65MJ39
	e0lFX/ax+GPFiWedgLG1DucVDoTJ39xjQx1vaCvzbmQMGRs99NxMAB+eq67IzGOk
	Xs6Xt/Qvp5FCLE+FhUyBaLxaCf6gaS+9NKPf2Lt6vZp8l7GaR4CDUNBz9+PMsS2x
	WXOh7hgYAxS3lYKq3dKcfBl5VjMK0rWOyxrq8w13181RarcVrJSFBaDy0yIrDCat
	6+TZIiohu66vKLhIHDOeaGJb1Lb9JQpw6kTCWlnmjhdqamLXftfyMNMTh2GisWaI
	LM7L2TiJajdjdYmFoJ5y96v1Ga6UAvzoWRw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523ssu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:40 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so1321792a12.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900079; x=1797504879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
        b=TTUslYN+/oLLlOWjbaR9H0EsSNb26OauttIEARCaJoG/jtH7PDt9hnCsQ7YnLSAt2G
         pmmzWdknGVDaDKzVLNHlslvuei1OlWBlCoCDfr53ySdbWOq6c6/ejJtLH51VzJ8ssvbW
         K7kO0t0lGwkbHPmJ4leV8JXaVuL0SkgiQx498pR/ITaZAsOXXUd7K5PC3/6QNExtCt9A
         Qem90JW9ASJX/eDf5j0iarHEtyFSTpgxUluFo8P4nxsN3WVUC3jnoZPv+veiLDNX+OhN
         VxGAT91rolJU7qXFXIwd2AzgfIr0D9jU7Ph81/2bnSIO+CSK8TvNDaw5G0Vm5o89gihL
         rYVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900079; x=1797504879;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
        b=PLxjwL34/l3BaUT1KoAMPDNmfs94MAr9OEkW4jtzU8TNsIg9zjRY9Mtjn3MsihYv/o
         GSSkZRCDi2Dy7NwcEQmd+G5amYqOXmQcmw5gCyl1I9UrWTioESI8K5iuDlG71vrfO+Yl
         Csq+9d+CjhfiiU/nYbnruIY00FiGTDmYoMS/IEKoh/UxKspq/ZyomhGNSBaqYexMlerP
         22cEJe+O1yTUQZ0FR+dufCYXClg853MTBPc8XLokQJ/41hK/TYQiI4kArGk6iQyN3DaB
         50J637ATGO3ErvsEJiQg9mDGVuj6Ipu3qewZXED5KvwpBwcTiiZngoB2u0Cs2+OhvSFk
         KCMw==
X-Forwarded-Encrypted: i=1; AL+hErGgj/cIKMe5IucUs0rD8y8oS6PYDus2+pzZtoJyWPstwQELrP0V8hqu+WHqcXunCvTemioWrbX88LtZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9T2zNNll2/4VVEKytkRjvgCUTIjqHyKtuqIt7Wp65MGVVnWJlD
	rY7o/YlChPakbbN0lSpkep0UoPR6yAcS58CkSR9IzO8YLeG0R5DFXJIMAehsYchOctUDoxSU3X+
	w6lxQ6nPU1cGIaD9MhKdRT43QYJuOZkNU9aaCbb++V2NZzgftVATRLngfqRJ3mhiN
X-Gm-Gg: AZFdTZdzYKQMHL9BaeO2YEVHVyAU9WBkZF1clcKNJ3yRxoEZfAu3gbLOz/1zg6Cvi+L
	R17lWHwg5D7tAprXjwX/h1vpeOoXkrU2REONNFkATLVT7pb6VyBoS/RdyPTxx6L6qAnq9Y1urdp
	xuWQsyZ+ikpbICsMuE+Nj0TyvZ7ihxGZwE3gvwJGdSRrx8EkKkOyoB9M1KMZtOHazAyWrYXzU3a
	nx3rA27lxiypNnZ+J498lsbJKbzRQRqA3P8wSiFEsSZtBPQWPzKKJU13etxFX80AFpoCgaUKATL
	HejLETWHwcA4+zUZYyBHvg5DeCmI/eVCv1H6ek0gRY9THxU71S5AIH3mj4zkJN/cggYDH5bsawg
	YWF0vmmUpurBHUkxlkBkKU6tcVrxj0lpfbwvgSTJIP5wYQMvqQZqoMb0/ZdrDhmqQxXI7JrEAjY
	0pm+fByk/j
X-Received: by 2002:a05:6a21:8cc4:b0:3f9:357c:bb82 with SMTP id adf61e73a8af0-41c5b5d76abmr5434769637.52.1796900078993;
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
X-Received: by 2002:a05:6a21:8cc4:b0:3f9:357c:bb82 with SMTP id adf61e73a8af0-41c5b5d76abmr5434736637.52.1796900078542;
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 0/3] arm64: dts: qcom: lemans-evk: Update SDHC storage support via overlays
Date: Thu, 10 Dec 2026 16:24:25 +0530
Message-Id: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: zZpTA_M87QNKqmuHXicmUlN5piIjY_XX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX8kbdQbAf8Uzg
 3UmYenlxbYi0QBFkHpTpmQVAErLgJVklMcMi3GgqSxvjAt7Paddjic0ApEHJ3SX7YSieauQ+/4p
 g6ccUoGfSXJYUm1f34k7TGKLK/hI7YOY24WW+ReUT18oTmmlsrFjpF7NQwtlzvBRN5MIRLq0IqR
 Np3eBsUTasc+NGPisLyRa3yw3DrMJW1JXzS9Qhz4l/F1LANZop1PSvpfYutB9oYwb8JfE9G8XSb
 Eaa1ufWvcL8+kI1BGdk00oibaNNuEcW8AtLr9ePJDmyUWz2cO7QANrAJ5h3JNHCdNvngfy1ikC4
 b1KkibkEWNl/7CW9ft7loPVjqEN/gCUfD1JL4gmsGsmqRttof/fVRrkZWQHMUQJ4vmJKD7lZrUX
 O24PQvqfrZ2A0qEpcJfrJ5TTQJcCYlSl2ZIdhGBW2/ZX156xy/7hX5Mw+Thib4yah8B9tdiSOwR
 3IMk8G14OQB+YX3mL4Q==
X-Proofpoint-ORIG-GUID: zZpTA_M87QNKqmuHXicmUlN5piIjY_XX
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a84f0 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RDglhcVZbWLw3zPQptwA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX2aVuprYZiGyC
 sUqGeSQG5fHxEwsK0hfsIaXL8eoFhbPx1ktdN8sq9DStBYSEfi32bmiiZsdYOofQZiOF3HZQzOr
 U/LN3/l29kyC7t16GoZNHqajqo1AaVQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043

This is the v3 of the series that updates the device tree configuration
for the LeMans EVK board to support dynamic selection between SD card
and eMMC storage.

The LeMans EVK hardware supports either an SD card or eMMC, but the
interfaces are mutually exclusive as they share the same controller and
resources. Previously, SD card support was hardcoded in the main device
tree, preventing easy switching to eMMC.

This series refactors the SDHC configuration by:

1. Moving the existing SD card configuration into a dedicated overlay.
2. Adding the resources missing from the common SDHC node in the SoC
   dtsi (CQE register region and XO clock) required by the eMMC
   configuration.
3. Adding a new overlay to support eMMC.

This allows the bootloader to apply the appropriate overlay based on the
desired storage medium.

Changes in v3:
- Rebase on next-20261209
- Add the SD card and eMMC overlays to dtb-y so that the standalone
  .dtbo files are installed via dtbs_install and can be selected and
  applied by the bootloader at runtime, in line with [1]. Retained
  Konrad's Reviewed-by on patch 1 since the only change is the
  additional Makefile entry
- Reword patch 2 subject to "Add missing SDHC resources" as it adds two
  disjoint resources (CQE register region and XO clock) (Konrad)
- Add Fixes tag to patch 2 (Konrad)
- Use the existing vreg_l8c and vreg_s4a RPMh regulators from the base
  board DT for vmmc/vqmmc, instead of fixed regulators defined under the
  overlay root which are not merged by fdtoverlay (sashiko-bot)
- Use lowercase hex for qcom,dll-config (Konrad, sashiko-bot)
- Drop drive-strength from the input-only sdc1_rclk sleep state
  (sashiko-bot)
- Drop unused header includes and fix indentation in the eMMC overlay
  (sashiko-bot)
- Rework patch 3 commit message, also fixing the typo (Konrad)
- Link to v2: https://lore.kernel.org/all/20261125082055.488583-1-monish.chunara@oss.qualcomm.com/

[1] https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/

Changes in v2:
- Propagate Reviewed-by tags (Konrad)
- Segregate the SoC file changes for eMMC command queue feature as a
  separate patch (Konrad)
- Also update the corresponding resources in LeMans Embedded specific
  DT
- Rectify the register address format (Konrad, sashiko-bot)
- Link to v1: https://lore.kernel.org/all/20260826113206.488991-1-monish.chunara@oss.qualcomm.com/

Monish Chunara (3):
  arm64: dts: qcom: lemans-evk: Move SD card support to overlay
  arm64: dts: qcom: lemans: Add missing SDHC resources
  arm64: dts: qcom: lemans-evk: Add SDHCI support for eMMC via overlay

 arch/arm64/boot/dts/qcom/Makefile             |  8 ++++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  6 ++-
 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso | 39 +++++++++++++++++++
 .../boot/dts/qcom/lemans-evk-sd-card.dtso     | 25 ++++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts       | 16 --------
 arch/arm64/boot/dts/qcom/lemans.dtsi          |  4 +-
 6 files changed, 79 insertions(+), 19 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso

-- 
2.34.1

