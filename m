Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826901;
	b=XGhuE8faW5S16IeOvRseZZfz4BHKLuEm0BhbPUUtPRzQF3PJvuOTEleyyEuohVhUJdsk
	 MLCXpDJPUyyB4zoncQBPBTd8y4Yi0ZwJTowt/vbecIFE/OCE6nj+clDc85Y4V38SWV5Cu
	 Pwh5YofNnciaQUkxAroJXwOA6QDN8v1Gkgg4zavvlKCgtNbACnGQsN8zwCrnXyhtu9b2d
	 3kLs9ofkYykVRm4MjTPPyYYEOKxOaNovcYSqN355m17xXmdfoAYKgXWWSJgpkDiLENe05
	 9uNZW7UpJ3NYgcM1YWznHJbBTBaSY4qSWBg13sFnITZ4pMnhYAo7YXJ1xS0nVg/PAPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
	b=aPJATnEefWdiihtmdJVrOHBvTQdgZLNIX4RuivKjwBa0wBxJN20a7bvjXc8G8dZOmNMF
	 4lTpZEO4hfnAnhluAEVWqj8U6mlAffvZKzahQ+i2Ji2PxrBFELHCZQG1Id2JvjF0x+ruF
	 2RB+Oi4qr7mA2A6mX+MsJkuHVbUB7tjeYLsLy/kd2xHmeQEQ4a31mmIyjNwulvGsU81yg
	 vAc+S06PfAV1z2ZDkDQoHP6Tq/tlGp0xmNPrBTxKWP8F/4RD+tVt/tKOpBSAtuQ3kHI9q
	 6ZAiYv31DeOKF57URVma+RIm2Pi7keAfFysT7gP5kYnJWSNGXvCUjBdgwAL6s4EMhHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkIm0C1x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuKJqk+1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DB1606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkIm0C1x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuKJqk+1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v0Zr3810320
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7
	dyxpFeVw=; b=VkIm0C1xWMSRUwE+qfpKJHD8TJooW4+H8aXS6gVpe4GUNeqKOa0
	7/Kp4dgKu5PJf9YDfTtmklmk6hnZX+GzUArZGsBPkcGrAUbqpNudjEmfcWgNoFEZ
	KbfPgMbLQko/FEflxe7TPzws0aDtV8+HHFFVf1P00EdiCchjieM0SRIozz30tN8J
	RpbjQ36WeOOt4d1jeDQ3dqohe+swComyiT0Ntm0pcylWIIPui5BrUFwMIyPSO7I5
	wx1d8nJQ8HK+zYF/nh5G9EsMU/ivaRpLoj5tPQ/acfMOmYZY672LAHcZM5GdPJo0
	Rmxlz15vkoHq/8xlpIAj7ikOVnI7XN4tMvg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfch9s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:21:39 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aad61c18cso4449044eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826899; x=1798431699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
        b=KuKJqk+1kxkSHORxOjfVZILMvAneinXLmJQQHUbHKPlj4BKbObfTkLF2rQ9MbSPk1c
         NyY0pg1tpLQtDqw40uMVPPKCRCdmdhbyb6ZLdufRikmgUDYKKiGGBEoaYBvVMEgdjp0Q
         Mm/3xX3SE6d0eO2E2JwcE/slV9CPdz4aCvJOAk9+WWFFPOX6Ajys3gEBgF3DuBAm4qCh
         0c+YS7XwMgTUYb860d5juepPykaWA53wdfZAFClozr1W6/KjM95cn6Tssx/Fx3B35Zx1
         Ek1vqLOaTUHsLx2DSfn4eaTlwwSV/GeQMgtJnLhUwa68xVmRZjP2xtStmiKYFUx24n3+
         mkdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826899; x=1798431699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inVda074iIKFDkDkD5mZ95avAyalIsgYPU7dyxpFeVw=;
        b=dW3OHlTLbDeJS16FF7mmDNNrrZfQwZ+Xx0ig7JsIsxNmY11qFl7Two31Lsnc6lS+0d
         6wDmRUCkkSLNcN9i7wraBWfdDyLX2wBkuLW+bmo3HFSk6nQUlxP7/Nsu2K1GsOTGsMed
         e6qtrMetin5vVumpUtDvEKkIt1ITqMbZQ05DLNZSklXFPL4YmJz+djCqFHImbpVQD3t3
         TrPrg0HeGzOZMjT0T8zxLPaPRVr1yLqwgrUPtj6rhzwXx5/jkLUVfbx4gMp6G76m4+bG
         ilmmKNeuMf9DwphMI9pcEEtiT1b+K7XEvGH3Cez77bRPCitdoErViysKKMOmkp9pqvZm
         fVYA==
X-Forwarded-Encrypted: i=1; AL+hErHZbas4EqpNjmShSDYXnE3KmSbi8B+m/QjT5sh7k5if5y8PEiv1K34WATcXvuAUVlEsDjMem5/+wCpF@vger.kernel.org
X-Gm-Message-State: AB4q+uG5E6r1OQeXhKeVG52S5kXtAAyXahyJdQkaD1hn6nqcvt67z7xf
	QEcBZ+iTGc+rlYqj5qAgLlqXTy3psxKbL6O5Hsv7WHMKo8RyuV1uDE6yJmVTKoFdrXWkLfajl2k
	PSRSJ0G/3kLBE/j02NN997SjTXhITeTozyFu2V83qKS6LO7S5R1u1B8fangXGYtmm
X-Gm-Gg: AZFdTZcq/99jr9cTVPFLJHwaHJRZKdjV/bjtcwMcBJwjw/j9Taa7aewm3h6s4hXaGi7
	s4xoaJbLC/b7E4P16i5MCObaV3CQ/aDzbNLrzpl2rM6GGumaVY9CbMxWzKv0Q//XTVWvq0geses
	VG6B3MiYy9LGX3Wvags+zlCUZGFEzzRDkBQX0mS+25BZW8uH9JIMOGX1FbGe+6ZytTXHbXzR7T9
	en++m3zfbjrNWYbpkgJ1UmzitM/oaQAq/so5vOg8uZeAGlJRPmx8SGX6mZO2QqhItz/V2l/TonM
	19fihzx4hDdfnmV9G+d2bUxuQeYDpiCNr3UTUKg4r4wV7L5j7VDK+I1T8DKvHiMzVcuGIm5Z0D1
	g/NPLWudnt7LZbAVhP4pwR3d4ZZe8nj+qjkzQiz6GXdfqmxLaBoCW2rWFpeNkdDMG166JWzOh3O
	n/kiTk7uqWIzNootZftvPMFu1zXlwaBhPSY6jx9FeAbog=
X-Received: by 2002:a05:7300:7315:b0:38a:c08d:78d0 with SMTP id 5a478bee46e88-38ac08d79c4mr2933151eec.31.1797826899063;
        Sun, 20 Dec 2026 20:21:39 -0800 (PST)
X-Received: by 2002:a05:7300:7315:b0:38a:c08d:78d0 with SMTP id 5a478bee46e88-38ac08d79c4mr2933123eec.31.1797826898626;
        Sun, 20 Dec 2026 20:21:38 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:19 +0800
Message-ID: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: eSkJxu0k7L3v_Ke506STMD4Vh-dFRkTj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX14fX9f2J1enO
 hUTmjJEw5oFxbcVhEdKtw/zzMa/bpVjcvX5JzjXqp0WUD4KYnuC7UddGTm+5PoyuHIPtj27vHYR
 5TU+AjTxSljd8tWfJD4bSyBwDEyRFcw=
X-Proofpoint-GUID: eSkJxu0k7L3v_Ke506STMD4Vh-dFRkTj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX0C1hM2ak24/C
 FPyBs+U/flw8LZbscaJZ7VJjWbFhuWDHRz4N8ulu4zFalKk0+3vwwmgI0tVneJhnXaZ2D9P9cbZ
 5+CSJ0tRmsSOcLtCSS6rzcmJH23POsoOvnoTUmJ5d17KySMlCvxTiupR728D4hf2h2lqWWkqMlj
 WuQDpxY7bCNSuZ+xqRYDmldpt1YrTtMPhjc9230autwbri23Y8WnUZ9LzGyVliLtK7Eic5kxZgA
 C2JSWSR6DqBBG5h2kx+dz6K/gmFf6HWOwoQUQf1mfzkYLmgO+JfNohpI+Kz73ehUdQlkVpwMSLo
 IWhGaOlHwQCih2lYjBco29otlnUjMHwaF2tJbIWQfYfmOzHLbq6qVlbztGOMPR2bo3UJGS6vM+p
 qlaFaibLto3yZJ4whWsIcKJ+3CFriOxrvg01QErBU7DuLVE8N0jqJglkxzV1F4tVIiumbDJsQDf
 cyC+qji8qCq2lUUj5aw==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28a953 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
- [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
  https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/

Changes in v2:
- Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
- Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
  ADSP2 is not available on "AD" SKUs
- Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 5 files changed, 278 insertions(+)

-- 
2.43.0

