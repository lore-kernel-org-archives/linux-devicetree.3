Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133888;
	b=4P/MD8XKkNokh+2rY3Nu1VZi+LxoOaBf3sj/X4A+qfgRVZlVMwycbKvfLqoOCIqeOtO7
	 U7fvuA8nULEQzMEiMeyvtamIDpv0bmdjEdpb8LtO0PA43ttf9OPuWO61gmAp0i5v5Uetf
	 DB/ksRh101wR/BCyfjMvmdTP/Ym9h/TEkmGfj1NX/pcYhm45FYbunLPnJRdiRZXoSSY+n
	 WUm9Xt0t9tjwkBf3souaWx82prZqNkrLDLcxZ17jp+7diWaVzM5cIhRPGPJmbdv4U/PL7
	 0XN4lSJjBG3EFDwcYkzyf0D3K1LL9UjnpuVw2w1XBgeVSWAKLN2mYWWIaV/QlwJgseg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
	b=bk4RYnSgRPD2yiQ0n1KfPqM5rdxNARaGTWCMhzfItflKMs3h0+9YniwL8fpLmmid+gid
	 LxcNJhqZTN27wMwjb4PzdDvo5qkJX0bydxFIiTeFpErb4kQR/ARB1TihQy+r5Q+i6SkPV
	 RoxzISdwzsN4lv5nVb29r7q0UqyxVqBmIxaUlxHnk+E+NOVywGBhzS+/3OW/IYX6Og08x
	 rbi8YulGQH3WCAtV/ZkxosjPwDMDCEOHyIAFCTr+xArgJegbinGvTCRW3ZiVJjP0Zgo1D
	 JphclVgiQwsyoovDi+1MoaRN2R6uoUxWd09ZJI1drS5RzzhYzRjnkqW79uE5zH0+iIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiDBAagz;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DB5606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 17:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiDBAagz
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5875663eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133887; x=1798738687; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=tiDBAagzstFHT4fK5txzMRnGVrU/uTMsYmkYCZs9yrtZnqN4Okl51pX6r1j8uKO8cU
         X7tV2j4OghCE6Wlp261R2HrixJTx4/x6w/1cFJ2+aP7CKC8H5CCGVAU7wevMat5ESVI1
         ZLBzTUvCkRXRML//PaSYPSjge5qGVX4erbto6lFfnnSp9VRV6d9zTI26winIsAnteDnl
         xXle3YB5Er9cDVpVvt3T1KCv3edJ7UTv/nJwzlmYpTg92R+GuOBanvpM9Hwewam69GlT
         2JdGZ03YpsCajw1nShg6sOMHfMIVMD4uoOrechC7HZWMIxLKngeU7Cg1IaKGNHxtHTcX
         Jvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133887; x=1798738687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=XusVk4Dg+hIh9pMdriD5c7irCXBTXfbV3S80gLpmAPKm+FNgUGjZL6ZRUdrCiOwRPV
         291fO9LvogqMp1S0C397+ZRvwL2XPkpMcUKo/bKgOqFpBKMmqot1Y883mbEbB6bviCaQ
         Rmup5pTdQKssKr6GhcGY7FVTp+KUPCeYCmC5emMJ4q5WH8ooLhbwPRz7gwbZYOuVX63H
         7xKPkBoS2VdhD0QWQCdvRZz6onp7cSguq3wO5JNxAHbSBFQb5rq6v6b22+XGYF903Voq
         9FYmXfv3Cigo5odu+iWbd266stifwX++RmkjM3TpdWsx62eQkj8mU3rXzVypVXj4pgEb
         K9Kg==
X-Forwarded-Encrypted: i=1; AL+hErFiBw9lwt/clgx8EsTKzTlTl4geuZqrYOEH1sBdvPGKv7scy0RdVW+MTOIamSbSaMX560LkmWWIHm27@vger.kernel.org
X-Gm-Message-State: AB4q+uFAfuhGt/S2a2Dc1SilopENmNBn1DugN96aFIwZwgV6b/jB0kGX
	ra7Tn30fYMxBKeSA+8aT93mRiITLoAr76vscbDecujA0uZojQeq4+aT6
X-Gm-Gg: AZFdTZeMBOP9zxJUinnIqeeCs8yflT5TmmjrQ2GrAId60041cia7dR29+U9xMrtoChM
	4qAtHd5ZW0ch5yCdDj1+kkicV/uweLv4yT8ZibsLMvGB6tHWEzrVF+QqK/pXyueAmZCiy+3gV8j
	qOfANVxtjTb7QJV1v+YUloLVinea1mV3eLAMCEnQpdk6Aim7PcBOpBurQRIFRwRGM4PD2EbGoZX
	+/QYLbU+34slA3P6bmc2zMTYd3ptZchpnS0RuXi8WBryb+Pq3phZq+f40Be51eLpqTjz9D2inUb
	TavyM5CLtjPfNYPIKQWX5RxQwtgvV0ssXbdVrMTLAF37mW9i3k2qGU7ZeCkta/sibsqepmyQeyv
	DRuJphYZDIgF7duyIVKUM6QTEhKLs3fYh6mwGqmoGfeZPGop9xBWjr1rB0hK93NBJD0NhTN4dDc
	TpZb+gKNAg0CW/pCxRx7Pk661Up5dV53L0ej3stvNwmVxR321nshDgo8dN3oiPn58iPKEq91BBc
	E1TCV/K3X1xeWtk0Moo15Rr+xjIMGHxKrEMjMnY4XiMxk2PZXAgcp7yZi4xGG2YmG6SZ6RbkWKP
	Q1UcWTIDJXTRSBjejrUD77+k1SkPwxn1ycu65zPyAm31w+w+OOne+E01ldLyFG+oNU78uVtC+mt
	KJU29KA==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr8070641c88.1.1798133886452;
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/4] iommu/arm-smmu-qcom: Vote for the MMSS SMMU's bus on
 SDM630
Date: Thu, 24 Dec 2026 14:37:55 -0300
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oy2rDMBBFf8Vo3QnWw4+YUvofJQt5NGpUKjnRy
 KEQ8u+V42wGDty599wFUw7EYmruItMtcFhSBfnWCDzb9E0QXGWhWtVLpQywi71uIUZm4BhXuNh
 yhmPbjtY6ZaTXov5eMvnw9+z9Ou3M6/xDWLayVyLTda2DZY+J2TIBLjGGMjWDUTN2s5colTNox
 96RdqbzqLUZhlFqrZzrzFYVidk+Tafm/SWqYTa7X0iFMi4p1XGoUnCTIMF67cirI444fC7Mh+t
 qf7fxQz0f4vR4/AP54RgvGwEAAA==
X-Change-ID: 20261224-sdm630-mmss-smmu-path-9008aad241f3
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2846;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AeXPuIUC+fY4tXXz8rAJBNjrgoI1hm85judL70Oy7n0=;
 b=9GVtwNtOr0dsQUTxmkwJ+BasndeEF0VNl7Vk7DXfzdYakLkYxNwmeZuA1ZBqWaOFGJ0+FQzZj
 cHfpJ8Y5kC9CYXiC3rgkvyDckG1zLUu+Jl4hZzIWT8Kut7AINRMvngB
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

On SDM630 and SDM660 the MMSS SMMU sits behind the multimedia NoC and
needs that NoC's bus clock: the vendor kernel lists it,
MMSSNOC_AXI_CLK, among the SMMU's clocks [1]. In mainline the
interconnect driver manages that clock, and the SMMU has no path to
request it with.

With no other vote on that NoC, a Motorola Moto X4 (SDM630) hangs in
system resume when the SMMU's clocks are enabled again.

Give the SMMU its interconnect path, and vote on it with the helpers
the driver has for the Adreno SMMU-500. Patch 1 allows the property in
the binding, patch 2 renames the helpers, patch 3 uses them for
Qualcomm's non-Adreno SMMU-v2 and patch 4 adds the path.

Tested on the Moto X4, whose board file is not in mainline yet, on
sdm660-mainline's 7.3 kernel with the helpers backported. To leave the
NoC with no other vote, the test kernel releases the boot-time votes
and has no bandwidth in the MDP's OPP table. It resumes from 3 of 3
suspends; without patch 4 it does not come back from the first. No
other SMMU-v2 platform was tested; a node without the property gets no
path and no vote.

Relation to other patches:

- Mainline does not show the hang today: the SDM660 interconnect driver
  never releases the boot-time votes. [2] proposes to, with a floor kept
  on this NoC; the SMMU is the consumer that needs it.
- The series applies on top of [3], which moves two lines that patch 2
  changes. Without [3], patch 2 applies to the wrong struct with no
  error.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/msm-arm-smmu-660.dtsi#L131
[2] https://lore.kernel.org/r/20261009-sdm660-icc-sync-state-v1-1-77b8d2501cb2@gmail.com
[3] https://lore.kernel.org/r/20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (4):
      dt-bindings: iommu: arm,smmu: Allow interconnects on non-Adreno SDM630 SMMUs
      iommu/arm-smmu-qcom: Rename the interconnect voting helpers
      iommu/arm-smmu-qcom: Vote for the interconnect path of SMMU-v2
      arm64: dts: qcom: sdm630: Add the MMSS SMMU's interconnect path

 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 arch/arm64/boot/dts/qcom/sdm630.dtsi                 |  4 ++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c           | 15 +++++++++------
 3 files changed, 26 insertions(+), 13 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mmss-smmu-path-9008aad241f3
prerequisite-message-id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
prerequisite-patch-id: 0396387d2b7662f98e51e6b6ab954be97a4c7717

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

