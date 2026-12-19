Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680958;
	b=zB9/OSKNW9n0CRz5bbOvGUnJ/OTfRwnMviEzfr7mVOv8dBCQU9l9TAhRaLxOSj165Jzs
	 1R8Eh1LkoiAoJKCZAhvcoRwLf5vJsdkxqzLwANikEkR48sEmhfRTjak7yluoGaG4N6reD
	 rXvQbLL3qGfzDOaRAF46okMVBIzNPE16DlIVtU29oPql7QlWT+Nn4C/8jouvaHDNiWUh5
	 1NwOZEZZeIdJX4O8CUAKXYRqlgeeU9GMorEIvlXZjrUbDHKDe+3TdILHcZMupJf/r2ift
	 eGfa4Vq3YqbWyM0aQJkUrG904I8WBRoGOPZ0iciX1dMQ4iLlabuT5i4UJzTDoF9o1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
	b=yX3Wy6V8XThktvNy8lHCblaGEs1qPc3mwZ2m+BWCeiTCmt5vhSf9BPM+SBJSIvoUqa+n
	 hH3q/qhD4QG7xMS0OfPZxihNuoCpygsAxpQFk0edq2XCuuKXW1iqWWBhUkwxIoGPJWXnv
	 dRbFb4sM3u4fAPaLvorC918KiOXzgJApx7b69AykzBHjvqnr9UXpfa5w4Ks77Uh4i3lV1
	 7MIp7PEBrgxGluzGxgj0JNaMoJ3ZJJb3AD9K3MHw8LgpOPsA+gOemaD69HaFT2rcbYebw
	 UHh4mxDKzjVyPAswsU3TTcHViNBgDiuMlw1FaKT8xTUSupJOsAmVfqBrzNwKd8NSnLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DCYIV0Vv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E1B606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E1B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DCYIV0Vv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u9xU4062565
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=; b=WJPodTQkmJpuSffr
	tpU5cj5T4/D4UWQpUS/QLOwO+A/irSAr3iuaVJvZiHm5057n5uw5UF4ar+s+xTSV
	QnQZ3tIFRq11EpNE8ZzMoPv2k7/nOQS43yIDutT2IKFO1HhHcvjnwtNuQOdIH3K7
	8agEJrs3vRbJI17SABbar1VfLCnqf9NKy4YF2+OSi7m+OcA63HRzxW6HVbuH6CLn
	bCdZ2Rkcbb/c4ULod7XvHq+iUzE9cHTbPuN7+2LqiqXnE9/1WcqYSIFPXXQrUslj
	yuWGH5alIuz6kmfUu1e9XvhUjliLragjDMgp3WMDTbUq8yw4gefLkMNx86uZDy0D
	PxhGDg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso636440785a.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680956; x=1798285756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=DCYIV0Vv2y8mEeD8Vh1+LA2Ynb1/dZbUy9UacOeogw+DrzxHHPO9rLYw/2O76E5QBJ
         395zAiSbMBMjjvPIVn80UCKvHN0WITefPOc5+edO6nIdmFo12bjge7fv2r21Tx0BOP1d
         EXl7gmFEl9Kjil1XufBUw5YUPMg8gbPs2T76rGw7vuY5GmWe1Qco+8Py2n5lethwfJ7w
         LeLrolV0WREvIBad/dC2N++SUsGjZ2Uy5LphUuEF8y3oWAJk9LjCdryBRMdXrNZMTa7u
         IdTfEnT5Q3/hXnMe/vO8TPr9jClsoPatY0dYWOdDnFxd4dSckdJE/By0Rx/Dw/QJJHpU
         mmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680956; x=1798285756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=dX6Qpd7gIx+4AKFfecj6FPHRziFFU6PF3vvG475TQ3OtpRn6lUssdVaISBidIv24QL
         Og/S6npzCC42v0buaPON4G3l4QLLqwhtMVFyKr3ZVFKHjmdzkA9eM7cqJ2jkX49kpY6q
         4uMgF5GK+6T4u5izTd5v2wJhgyWOCTEZMkyHjk5MGeg9J/kNQ3JMlxQKHkMcTHB0wIoe
         hhTNkWQPSsicH2sDvm+RJUWrH00p01hLNyccz4sOQhnaD4Xv+az3pT84yCWtkFZDWTxS
         VtMWQ+1yH5/MLqVUKmQ67HgzZIOgwJW0FKuHBFMwObRjYV3y845g2i5XhkRzMabSurui
         CNVQ==
X-Forwarded-Encrypted: i=1; AL+hErG+aoMu04VLnOHvgLh0X2YvayrdG/cEIAtR7Z5XahHv/Ee3dZ5DlMR+PmQKErkUZp9sfD4mBj9+6w2/@vger.kernel.org
X-Gm-Message-State: AB4q+uEJG48gNDO+hlpd6zSIk0mJDQDNAT3L9guONUIVpgXD/t0TVaSA
	Nft4qYew9qLgOlYU1HHiOwWpJCBf07jCEnsv6LD6saLImJp+SL/hkCbJfG/p2xInZUa5gr9U8IZ
	izVledyQby5Rv7nG4pMy6REbjaAz9nNh8v6DeaALyQ00uUc/yPgVphVJWIZEQERVV
X-Gm-Gg: AZFdTZeAe4tdCM44+piFDIhbyw4N+Uog9SPK+LM5hrzEX8+Vgw9MlNHQD94dl7wvsKm
	Uoslx9S36uDsa8jRZNMSvKoucnVzdN1A3wkuzLgTAjgyIzf59OHvchoHSUv//tVSfVeEbQb7uaq
	fduvCe1ycWlt2FOdLIPv5k/CDQsX92GXdMDbtCE9Xcz81UeWBkt6Kn9tUN6qVmSwIktg5ciyRB3
	+l7RIgQeKGq4B8bK9xXxL8hQdV06llwF9ouW357igHV6odbjVCOn96uonPdOVtWkx4n7QXhuUg/
	rwuqB2F7qSaI4sjf+FxjfCyFGUvswQoTagFo7WZrOxyaMZxGP/0NZQBIXG+kqE3Qp4auRBe0kMw
	84n9DJZ/8yJKEVjl2op98c/nzadbnGenqeTCvgbC4lkPC2LnCzg9CF4DCQ+IOHihTuqUTFBoWdW
	+OfSAHtvQggcunFlU5fsdXwW3hHJ44KF5WdJmvqlRlQpM/lcPPbuczuQjpAUc1KV3Vgf0UUF4V
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101772385a.83.1797680956022;
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101770485a.83.1797680955608;
        Sat, 19 Dec 2026 03:49:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:51 +0200
Subject: [PATCH v2 04/18] iommu/qcom: don't report faults on context banks
 without a domain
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-4-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1247;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=e1fGyEYXsJXlB48pNkCXV5HUbMtthePuVtnFOs9J6+M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ogPx86geOZLLJFBV7iUoBNqxi5NuOH+hMv
 Q9JIwNWLTmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bYvCACeYBx6McyuW1utmlHD0T15KeYJIiyacjzB12cFON7ghsX9JoGVsF9lSDR0kf+4GTkAMuI
 dFmZ/cdgXzupRzCWILMCAl4mM2rzNCxLwmXJnZ2Rzx7YuhjlXEhhfWrhMqTiPiC8sbyChLt3Vo/
 H7pu9MYRDpdeetvhOn1Gnns1qwBcAG9egdJhWZJfe8S0l4Sx9SDWVualnjEr4lm8PKp6b01epkl
 1NuKFBMXJBGoqsxi3+xdk7eVVqGI5m6BevLyGP0xPnwSJRmAnfDllA8XpZCQjBQ4tAX1gH+YTTz
 mgm9qTmKn3tVYMIAyMxruhO0Q1Gif0Nw1lwU6R4w35pxMaZE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxxYhCVnHcxbT
 XeHxJRftc/SR4EkpBzuR8UYdZCjMrH2wrrljVG4A4lKfqTej0GMFhUnvbCcjm5LhB+p0Yd0IXMq
 UoBzfWNuAZEzOaoUzxtn3PEANiuGrqbnqTqGuxDTemMVmR1aq1PATrd5V0FA4Q+qgMA1TEpMD5m
 1qOHlIrnntH0YLcFq8AWvL8vcf/c2AqqU4F0mlcasMlndgUhoAbsugnrMhDUASkmsNMAdTBBLIU
 Lj72tgPcnpXMuDRdPbAlstKf7cUHAEkGZk/4jomvf8m1bvdFdDVG/ubNyY0WV4cu7QjcftUpmbI
 VQXBURO9zY7tS4v8Vo0K8vuhyz6V42dE9Yo8Gf/5NNnoBxlFa0m5ICc/G7cp67KhAXDB8Prc4xo
 NKVYQunFsrzZFL4Eb82LYrPupdCd3Y4d5UaQLM6C6kDYkJLRZYtn53kWf2Esn5jz7i6vKMb5JpN
 TpWHwqafMmUN4rl23lg==
X-Proofpoint-ORIG-GUID: utBTeyU_gMKhS8GiHdefF5b4oMkteeb6
X-Proofpoint-GUID: utBTeyU_gMKhS8GiHdefF5b4oMkteeb6
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f3c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=xmDQi4VeJV1Yj6r8B4kA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+ySbeujgHAHM
 On+TD40x++eWChtLEpW3RCgz1riZFrYoeKvU8rOUAFXhoIlI+eNaSq1B9PIdcxft+i9uAX3q6YW
 Yb9nzed4drZt4QsEqdXSl42XJphw7o8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain.

Only report the fault if a domain is attached, log it otherwise.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e602732d9f1..a54765620d23 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -202,7 +202,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	if (!ctx->domain ||
+	    report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",

-- 
2.47.3

