Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226950;
	b=bZoevoFf6zLSBieIBMCiFvNbuJM4v9DNaHMqTrfmxnjIImpnGL7kEWStF/g4y3NcgijX
	 VEEsy7ik5MMaH8m0cr5p/sf/w5eKl2+RBYZfjo6pK/cXHYoXvBXROI1mCWA6MgeJ2kO/j
	 qaFfbepUTgXfs9xTFndJCSbGqsgPMAwMusoOf3Sdfkjgk8bVs0JdD8gEHZm75zSUpSCy+
	 jVRTHypB4l65FpC1LGHNPY8QSi4Z9fi08jxb0mn+pFz9CUu1uaBhrc+znML0xHHJiT5jn
	 GkDOkRdiaiTqVbcyyScOeeHbAjCVSoDhyxKyiBf54nnOvAqIRKUPDmFh+1kdiKEXwsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g+ic9CFRoWsWDBTrCwK3gHUc02Y8pVwvofQ37lYrslE=;
	b=IoRA9fZRmqfq0uPETAxoqcPgxVkZZ5IvwRiAl4XlZ0kKgh5ZIPvkjgBtDugjmb8fX13z
	 z2Z3IS/zFBeSRjVjbKLMXKdC3bOFSmXwsgiDa8DBvlGtntP2A2SGjj4okoNJ7pbLm8R4u
	 HHZrI67EwhAFtZeoO8xk9I9f87Y73kHNlpST0irqx+7wKMdwX5cYTnZdttBMsK7LTjmqR
	 LtDfY7WSKlSngcFVncS06uc5zSrPpruXUQCZZ90GqBWNb6tCZYym5FzI9r5TCoogJyfiz
	 /iXf5wycfDk3ZYliALJewyKhzYKGN0cv4yX6Et3FcP77MkaqAwpaliiXaZtlTT/WqWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZHCgMUh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RfkMyf8K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3E8606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZHCgMUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RfkMyf8K
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQUGE670448
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:55:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g+ic9CFRoWsWDBTrCwK3gH
	Uc02Y8pVwvofQ37lYrslE=; b=fZHCgMUhsy8JJ5YksUd3wxNrfMSYF3a67WpM2N
	vLWf6rflKdidrKoDcbmglYy4OGtZ66Kf4JPZIOPKzJEkxm/DDNOhvVlft4WD4sFo
	1B64322wSzFpfVsPIgHkjgiaDFm8MqeKr8bbhooRvW7RAwEr3zdRD8JvIZbG1pGJ
	d6YcnXxZQ2zqLopfbal/x4Q5l5Zz6MDBnzb8xE0q7Gvem195PJxZSNC3Pvqn4e4f
	VUWK0QrdcDO2Nvs35O48U1xsB2ugD+UFH19SAr+aAjbt5yMsx8sIWS7PnaGxDlz+
	kLULgkmiADgFRd0g+TfzUA9CpPpBAKeHGtrr4uwEMp9mtLNw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y0xq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:55:47 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so2327761eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226947; x=1796831747; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g+ic9CFRoWsWDBTrCwK3gHUc02Y8pVwvofQ37lYrslE=;
        b=RfkMyf8Kq8cvB6RXl0I7qBLZuM+Mbn7fjrI2WKS0ULaTboaPAT1z+OoWTZszcaAlSs
         iI0PrXRVjkeKRIcIsEAbmPDpNdQmRyqpKXaWVm/gSJLdjVyT9lsBtSNZCKfYdrYMBdkK
         cgxkFDg/ErMAoJBDb/JE2adWC4QQecy0iksB6IZLFKTODjOjtcOOGheIcYqCBkcbA8pR
         25SfMzMdDa0YDAr2ii7ntFYEu+hs0Bjv2VevQMDsNI1uGIKWmOXFABGopvzxvghp2vT0
         1KX2bwNoTOempWOQ8kRUstyqKEcDHFuIWCSZ2flm063ZyB4eDq5/KhqpuHE3mMyKgqLR
         fxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226947; x=1796831747;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g+ic9CFRoWsWDBTrCwK3gHUc02Y8pVwvofQ37lYrslE=;
        b=0S3NF9ZNg9ml2Tjg7kOu2fp8Zwa9qopmhwQoAk7C7ferCqVvzH6+z6iwj5MuZD8rsE
         EzaEB5EpMbQBPYcVmvyDLSFVKzMEYcfOTT+i6K5wyrQNFAn7uUKljFynNykfTucoEkDs
         0u0yJE2FgVl51uhF4jZeTNcbLuv1yFFo/JeMRcqtXx4olicjOMRUN2diy+c8Mo0xboSD
         hLZw7pNBMCdHAOekm3l1ycXf4VujAkQLH4tpGDpxl32ioV5fZt30LTwqlFB+FNVBhlkp
         btIBcRzsEqFXxpr6LOsKU4mS2dWDKp/QEtJDEXhD65aY7lQRw8MwcTXu/cht3ZhOQ3Ju
         ttdw==
X-Forwarded-Encrypted: i=1; AL+hErHeDMqNFxaXagwxH7Y4IAuLfbTbveDTgBYfbLP4PUNbW8Z9DRFcyWL43yMEzUDMX0XuzwxrGtpVK0mX@vger.kernel.org
X-Gm-Message-State: APuU4Z9hJkFwXLjgKdUN+5cUho+KdcLRaXYdpswm5Z20vzElC1Zu+D6Y
	vwXX9+jzBdK6AVZN8PZESS5XeV9M94apZLIrzYmLbUO0umsvbZWagW7VdE6zmMqoQpBvQ63EQA8
	yqfsFDni8UQoDdGRsPIREyq1WYVcNZ1UwX5tfooVNwn4a3ibkwwFJfazDQ5ms4DBn
X-Gm-Gg: AZFdTZd182aI06H9zDWGfw0gxUPGAzEAEmCaEQcBH6fQpc1tFphlE84bn+h3YCFdxsZ
	wnwDI71L/TalyfQn9kU6F6YbiSpfJnIF/aT/mhsTBnnLIog1OPxk5wOMPcYwE8P4lwUG98nQb/Y
	+WtDh/R0aQDViH1oxSe4O4pGK+a2YLC+z18CcgLwMmo7RGkxvPy2Gmf3cmRZjB9rRr0fXjNxfWT
	2Yqlmx3G1E7BuGfWLAlzgq7L7ChD/es7oYdHcvw3mJzXsMRnoSkZu4VumRQ7hgo+gSKqwPr5Yq1
	ssiNLgCqsX5XlG4meDQLU+FWW8FTSKIrCu9+hf2EgKHR4vnQO+Ls+kIuoumAEYs8zJ9V8qQ8Bph
	1QQtWio1iV0RMwXp1lcgI9wmUp3JQPpZmGK7WzfhwkaINtH0WTgBdqQDfoiO+diU2runTt0BknI
	UBtbNv
X-Received: by 2002:a05:7301:182f:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-385cf429e7amr39369721eec.8.1796226946751;
        Wed, 02 Dec 2026 07:55:46 -0800 (PST)
X-Received: by 2002:a05:7301:182f:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-385cf429e7amr39369689eec.8.1796226946234;
        Wed, 02 Dec 2026 07:55:46 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62387792eec.4.2026.12.02.07.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:45 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Reserve hypervisor-owned memory on
 Qualcomm Hawi and Maili
Date: Wed, 02 Dec 2026 21:25:38 +0530
Message-Id: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHo/EGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbZKJbmJyfq5temleZmKGbUVmgW5QKNKQsNUU3NzU3v6hS18AyJdH
 YNNnABKhDCWhQQVFqWmYF2JJopQDHEGcPpdjaWgDY+i0hewAAAA==
X-Change-ID: 20261202-b4-qcom-gunyah-hyp-reserved-memory-09da35c04612
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226940; l=1090;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=tiWXrySeVzEk+4MPAsWhgUDuUPgNtX/WEdxPDINBYyw=;
 b=VPn1n9YtPZeN/0fQ1dLgFzApYDW7+YBCkcmpMDPhE5F5mgF9GL8MnZoAj5wQKWRS3RJNLhoOF
 FF4I2+6yBw0AMri9TYz+d0Z6wlpGS86k0Akpsdyg7o+Blw/CDq2m/fA
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: eLfD-TnI-5A2eA1Borb7AcYWuzFO5s0q
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b103f83 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=oHgnK3auYJ4jCIElsvMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXwqydbDoG+D4K
 M/i4axLpdr1WksU+nA8TVLxBwDC1FpO/cIoKoavzOkjeMuwFOUf2EvCnFC246yQCQPFSASamm90
 ylb1Lv7aupcMtn8p21J2bsXvZiGTkQs3/ArKXkCN5bHXh8+4zWLIQJX0rLVcyKdDarRlnvuHvvh
 FWs3PP0p8kkWINGoyNUrApRBOyiq4sWM3MRyWpYC+tLhEpHOIq3Evii+9I/CMDDoYA2AR5Hk5C2
 sn1705pI6+UD8g27NRbnbMjYvv9KIaTSyWjmQyrM810CX4+SOXbDyck2o2JSUeRPsYVGuhmnemF
 azC3odAKPCizM+146gRKcn7hBASx3DjEwtp0B5oAQYh4yKPkE9UVRwhD76+MVhlj5YzRLI3slTm
 vdEt9vGXg7QbzM0aEvUHSz5heHgz5n98LGOqQgq8FKKPb/RprTFnJDDQF30cYgKQwbWx9jYNHvM
 CNKmitmUBIhh3Y02Nlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX/LOXpe5mK4ze
 uo+eqbMhu1WZD+D4beSewZayuPNJpOOyZeSOvf9xeiwwtSs3BblpzKd6a/snUfXKDS09vmMXOBW
 EOJXkUu7XdCeznNhDdsnUCXe7CQKarU=
X-Proofpoint-GUID: eLfD-TnI-5A2eA1Borb7AcYWuzFO5s0q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020063

Qualcomm Hawi and Maili MTP are susceptible to synchronous external
aborts (ESR=0x96000010) during early boot while
fdt_scan_reserved_mem() is zeroing its reserved memory metadata:

  Internal error: synchronous external abort: 0000000096000010 [#1] SMP
  pc : __pi_memset_generic+0x16c/0x188
  lr : fdt_scan_reserved_mem+0x2ec/0x910

These faults are caused by the kernel inadvertently accessing
hypervisor-owned memory that is not properly marked as reserved.

Add the missing carveouts on both platforms.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Nihal Kumar Gupta (2):
      arm64: dts: qcom: hawi: Reserve hypervisor-owned memory
      arm64: dts: qcom: maili: Reserve hypervisor-owned memory

 arch/arm64/boot/dts/qcom/hawi.dtsi  | 10 ++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi | 10 ++++++++++
 2 files changed, 20 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-b4-qcom-gunyah-hyp-reserved-memory-09da35c04612

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

