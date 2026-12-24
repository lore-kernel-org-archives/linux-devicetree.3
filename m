Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133912;
	b=WnbECsm2JgI/XXHwKFoBmJRyPr+spfxPuIcTUQiplyJyDdU1UwCEZmyZ4hJhSQXw9gvr
	 hlRuYDs1FCYxdl0X96q2fg9pHFGBLQ+Rxg9XsdYdB67Kt0000Ajcp0EunOGE1O+sKG/tL
	 CK6F8hvDJVaohKKGlDtYjOwcAuSdkRDX/3eT10ik9VcU4JewR00GdA1+vW35chm5pymsb
	 vrlLPOsqAIVdxCNHxScGDfc5WUl4bSdgHCZREHwfLCiUGzxUXr9okoOmN9asWGp/6ShF1
	 yvXAOQgiYOAAGTDmEdN9Diww4zFlZ0Wla+8fRukHEkzpEyB58oO4U3k/el4Jpv5jdNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
	b=XRMZin1XhFwK0nLi25qXsnmlkvKe+xi5caWkC4U8nzyl+p50kK44UF3sF3EwpjpipDT1
	 TLYV9sM0gBlZUgy1qjH9mv4OnM0ElOf7r2KqpWmPoK9LrhQxQ2QJQDfyojB/ayj7K6toJ
	 y9OpLDY+d8xinl2m2lmRXTUHXWoNZHr0yWXTfuSDJfiGRzxO9BFit4E/DpvxX6qt48V61
	 yjJkvMl7MvkPDLvgMyBPQC8Rpt9VCX0107r8YeDBgfweE38vRhfs+/H1P7lUOTyuEnHKI
	 6ttFw4pfvgcbYvQU7fxUXO13N9c8j9W9e0hY3shZ3LNFj0PWZgCtTzfLx/svaCFh4jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBM62ttf;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE78606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 17:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBM62ttf
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1cd844d8719so681968c88.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133911; x=1798738711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=JBM62ttfQVnGkaFVr8Ooz86ZpGGfUi4PVVqthQQaEaX0E1emcl8YC70+CwVwjqu37P
         b/c6/fcR8RkGihOZtBQNBRotNgavpPSLWNDNDl+7B2u24eiWhxv92A3dStEWfvRtOpga
         WOANAirVpsaIlIoaJlWL8XL/U5lsICUfkxp0ZuFqt2HROUnAMQU77ZoK6s92Xfc9VRwB
         QDWHIZiMOubXR4ZnooQ83NqyTly6NQPWYeePQA2gB7BAOjyQlO8L31PNwXd1ShCfYCUI
         rBBPW0xzkp1Mx/MJrluvAqefYlh2qCzBqiO97+U+RjGeZ8ut/pnv45hr5EFUg7mxEM9w
         +hzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133911; x=1798738711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=dFZaLZTd86u/mvSWPbMcxpdmTvV5s0rTZvTfPm6EVSKHb0bMXJ4ZVHHAcshlhTVO95
         IhUw5GgMed9tOClC6s8+OtCyaK0pYQJ+zCIyxyF6T/e50bHrexBBXMGriIMgqj4Moyvr
         dO35YL8NJzU3c33yYUUI82oZ1X2K4Vxo3qW0SY1cQ3wNlCDtWae7aW1r/NDAEZVVXhy4
         4BoyH6kbYEH67yjLqmZn0fI0kldP70A6yRpkdlI4ah7NSsn3BeemPCZDdJpB6Bjgk1ne
         bCPIT3Bb9TTnwOmPrSAuTRtVnMjTs/RF7r/ubqvWLieRPx0vh76LexkAM0Ci4hVNJfKk
         D8XA==
X-Forwarded-Encrypted: i=1; AL+hErGt24G/CwYTd4vKlSSpGshZ+gl12Zl+n75D3wZXuV+NJ+6X/45EOEgTZo65yqrF4h/f0NSR6IUVztJ1@vger.kernel.org
X-Gm-Message-State: AB4q+uHh/XZAVJJUQv2EHusgus+S9301Q0Xvcg3POcnt/DvliFQUa/Nt
	kgMzD/c9zXXGOhGVKoEH+3tsysWV8i9kkeMel9bBA7tGKWqdb7WxG4Tr
X-Gm-Gg: AZFdTZeeu+bYhmqrRGb592rolJeMY97POZdzEH7/ISdvldoMg0IsLvuZ17FHy5g62ET
	6Hlk2QKUTIwTm4upWlZUaY8hva4oy9vLOUeqF+oCB2vqs+qLHJKxr1Tj5xmRWR22PW8511//4Jb
	7HeFynBVFjpvtpgFTvRhozU/iunqnCa06h4k2IM6sWA7k31kd5K0WM3AEpdhLsoi0g2pAeLIZuW
	p2IBETvw3p7WEhsGPs6/kGLBHSu8NOBg9ncoaqyqp/2S+fNN1duG78wkFCYe7VX32G8r5038kml
	RsBoM+ysdKjg3b/hfizku1P79+bO7BCIZs3rDl8k0WEH7epzO/FlUmOhTEU+bcf4EvG5e89Q8Lt
	ecRz3vJaHKvmQRncnJha18poOoigNdcvM+WdR52YbOtmPzjSTvlyAmEPHwIdiV5BjSLdRiEnd10
	UvWG6cWd8VL7tzx1V1kbpUh8qtdUz+4sByUWQXm0dlnE3bTUq82ZN/XmvNahsjXbmqEsIiBJXD5
	JBf5VFnZTg8MHcuptS3gMhIbaS/yse4W0U7/PFInldDbLkKl165pvWh/U+id65epne7E+4uCh3Z
	Huk4Un/t6PVpCDI762Dq9KbYA9WPS0tXV6n7+TTW7g2PZ/wHtw4dC2jWa9s4
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr8253473c88.2.1798133910615;
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:58 -0300
Subject: [PATCH 3/4] iommu/arm-smmu-qcom: Vote for the interconnect path of
 SMMU-v2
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-3-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1546;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=TbWCSZNHWV10pDJB9P79nSFBkd0nWySjKlWDagQ/+d0=;
 b=+rRJdOdEn9BAcjgWG8mUVKVzPEJ8bnwj36M27TDQ22x2UNTfacAP8j6lJ99dfLPuNfXw2Qi/B
 8tsgaoWzqO/Cer8WI5xTwt3rL7OokZfcO6aCZI663PqgrUbZr9Ak+e7
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 needs the multimedia NoC's bus clock, which the
interconnect driver manages. With no vote on that NoC, a Motorola Moto X4
(SDM630) hangs in system resume when the SMMU's clocks are enabled again.

Get the optional path of a Qualcomm SMMU-v2. Except on the Adreno SMMU,
vote on it before the clocks are enabled on resume, and drop the vote on
suspend. An SMMU with no path in its node is unaffected.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 106dfd4032c8..63bdaec4235a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -687,6 +687,8 @@ static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.def_domain_type = qcom_smmu_def_domain_type,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 };
 
 static const struct arm_smmu_impl qcom_smmu_500_impl = {
@@ -805,6 +807,7 @@ static const struct qcom_smmu_match_data msm8996_smmu_data = {
 static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 	.impl = &qcom_smmu_v2_impl,
 	.adreno_impl = &qcom_adreno_smmu_v2_impl,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {

-- 
2.56.1

