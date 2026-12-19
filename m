Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680967;
	b=ImxHfGCZcMO+z3jO8lblVQXRpurHuv50A9crXBW2pxQJwYvK4Pq7r0MKu8OMJ8osYtTs
	 Gv06pF2IFbSeVWuZ5Zrl9TO+/SYJzTWvHaFqBqioS+Xi/mvv8cyD+a6GZyENrvMDmlHkU
	 EHLZm27Xu4uKpgf74yPusqUNU7jlJ9m1dC/Ao8Ywv2xUmqtHuJBHAdgdxITML8tUfWc/B
	 1m/VT0ExAwWvFwoX4trA2eOOyn0pzBEDUgYNxhNklNZWNCuHgloMB/Wc4+lZdJYLmomju
	 IRc5l/B1vjTOSv/+8jJjepbs9nK3N4gM/OdDDnSl0fegslVB6yTQEZz5GgPeiuz4Rrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
	b=VPB+5GEZBzJ24Jlhph8K0v//fm4+g1HpBO6DlJVlhHXYTHiwZ3Ra5Xy/MAXAG2mOQ/ku
	 R5VXp9iCYsxAjF/1vfRu19bzFUCjnv1EFY7/QOFo9y6z/7zcCrnB0jpvBnFiSPBASvu74
	 wv5Xmint0J1E9fS4TM/byhEc3s1pOjy1JZlOjYqAWinK9PoJr9jnlZHxJm8OkQeHagvll
	 U2VxDuajNuYo137hKBWIhTjznVci7DNjKWzf98fRYkI5JMhGlFlVdOMGR9JeUaROqaC/e
	 1jnoTE8guCOhjmTtmxy3tA0C/9ek+rIfbZN00BA23mKA3bB3wK0yGrLmq0GQ02cYO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MUWTz3ps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsjDFzEC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E70606A339
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E70606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MUWTz3ps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsjDFzEC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u29A427189
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=; b=MUWTz3psaFWEyGov
	VTGrmYOAUBHbRbPcI5t+tNTAxdnd/SuMbc8Vp1/s5Rs5KRK/UtokhthlXxWtDyns
	XV16T4e9/dTt7QW5DiuAG7g/rF9pvwn0Hi7a5PoRkZ6mXvbyc7t/Izc9xORDpuG1
	3TGCunl876M9liY2MG13TbgYmYqiYU6dZHKb/CNPVzeITRnI59BPABeKJGH0pM1p
	nA0wVNWee55+J/JKtGZgJ+8mJVj/xxmL8xzx5EO1QqTvCLSVZUcNZdGcqUcwqLXf
	TB/U3teRiYT8j/bpeC1O//fInNnhFbOz39UpluMSfuvRnrYhx/mX592ea4cW8GjU
	wJnvWw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0x1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so286609085a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680965; x=1798285765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
        b=YsjDFzECp4x7pki0kbwfPHhrYxDWAFRDxGv0WTqXPZaxDyI4qllWxxlrka5KuOS/i4
         n8tGDURpglMurpbs/5FiAa6RXN7kdTSLk+z6A4xv60JjOdmc3jsRk8LCi1eLwq4b43SU
         dU0k/SlHAvcWiCJyHzl8E7jITemyQOJN1/3aHoZqFT0iezU9cFJQXSjNLqsMiaBlJ5Ei
         WGRcQYZW8qxRT7vF019M/l9y2VXXerF7R8GdQ9iIJ+vFh5RKvZTOuAuGpU0FBHB3CFXI
         JGeVmAMw7nb7Nhvae9qymYzIhqFLNngvdY9xHcS3qVsV+tO+Ye9kg/oTPbX+DVGeBl5r
         XCPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680965; x=1798285765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
        b=dz9ovdZmUdv7im30y6a9Mu5gVGwSkVN+f3HKQyAxKsz48HzWpcmslP8nqtw1Lt9JI9
         kOWKOq2LbMRv5E4Yr8sO9RlvPfv0qhWF+FkUfOU1ViYO1ch4Zd7suwvrJGAiGgqbWYU6
         jVZN0zqphLrCotOsu4xog5kx4FSTV/kR1ftikb9AjVW8k5GWI1nxjlcOWGOfK+kJK9nW
         5EYz/vnP2JagIHwnj/kmo9SLoIiVQmIq8HSMQKO9laEtHGYFt2bxPlIiix9plV9FtraX
         tMsol9kPvH6J9SrtEWVY1HMVC4OK+ln2w8epeWNKr77X9VoXm5Z8RAqNKpt3zPxrwOnj
         kg7Q==
X-Forwarded-Encrypted: i=1; AL+hErFSQJwC+dnJCyp0bpa/eMBosrRS1/BTsDPmKL58pCbjRUNHiL8uwd4h+nNS8bBYpDqT3k7ilEGJFfA3@vger.kernel.org
X-Gm-Message-State: AB4q+uG2yv/jcpq+4B/OyFuSmIf+Fi4r1eaibdN/Z6OZCkuEsBlkXOeX
	srC5xjA4bVMNbwkpN/H8kUxk52j+nyh+sm4SB3Bt9KRwM9icU9K5JzC64L9uzuntj1ZfonyweXM
	Cu0XgQqQQueZ/KI9miuIy68qSobCMBNQuyCTi3pyIZiTGXBdCoRcQavGPzGaU5hYl
X-Gm-Gg: AZFdTZc5i2zw8vuHXZlvoMebCIZMmE+Bi5c5X3lKVd6YZ74z8NNw86N/G4sefokF+GR
	lLupJhcmC0TmszI8lckReFzWVA04Q3RK335zavxArXuFD3niR+6Rm19O/ZC/HsxQ5I94XM2HxLf
	+4VENgJ42sRi306Ej7/hxVF65clX4jEg3/RqaOaFeKrN3MGDT5LLPUyu5qUkdWOMUSdsh3l9E2S
	AdvLT7rULcv10qlWDng1UdoVEgl2ruk+0ozcLkCWMoukODqhAGoJ2y2vWtdup1dXihlSyEjmTCt
	zLd80loWxjYmyZFXMkGh/+tlUdwHRRuWSY74RZzumIoASH9crLvsScckNuJx9iKOsvaAVNS74cS
	po3j/MtKuU2nYwYZit685sVKF6li9Fo6+cFLn7wQ30Caf8qBdcrPaQ0b3tsdir9BLZFknT27aMx
	VRfsTNEnlCV7pxxlnj6TgjCMR6bdl8DOzJJfNMecVQOby/5dhadz8m0fWCFMgYGn4k7ZduCI/j
X-Received: by 2002:a05:620a:458d:b0:949:7893:397d with SMTP id af79cd13be357-951dc6338c0mr270726285a.23.1797680965278;
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:949:7893:397d with SMTP id af79cd13be357-951dc6338c0mr270719485a.23.1797680964608;
        Sat, 19 Dec 2026 03:49:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:55 +0200
Subject: [PATCH v2 08/18] iommu/qcom: support the short-descriptor
 pagetable format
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-8-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6081;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mYnXd8Rp4I4iqu3ZExAX+DzVE5FUSdaV4hp0e2OaYQM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8qIbs6P1nNKZlgdAx8CeAwuJkmvO+FVz3lg
 qiAyirg2IWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKgAKCRCLPIo+Aiko
 1ZbNB/9ziqQh/RMaP7w9NjagnU3FoZEkDINq3O9Dripm5oFp5hBq64eUSTa7lBR8sAw3dmRHLIS
 lEQS0Uh7kgSolPx0kdeDRVkW3HP/JjbmDvpgWh0yz2/8mT4lpiMpo+UwRWAFdBXMggkS1HwN3nV
 AUm0wPRnICy8HPhJ2x5aCixFm0WnzUerxhpAj6HFpC0BOSmdjXbc68mH6W5Oj1JEDpoKWB9GPKS
 AaD5auaVr4VAIvxilS7LWSTBVstvOBVJ0+ILERl0NusiEoPc8GolzyPWasXxsABJVpVQYbrmrcl
 49wDQ4nXDFhCoalO4938uOXOZ2N6pgTR6D9xBrzm9qd5fqOu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX6CDYRAHL8IoE
 /x9r5EB1p1sD6QiIXO3jGVE+5iCeBjVtGDo9AaQIPOLHxL37i8rbpUNLAdcJgwer8FgV1GZ8qpC
 iRGU3heuyX9TuY2/spLndovhw9ctZK7yH79GcV2BuPJQZbBw7d6j5pX2BFIhrtGx1979tNtbzCQ
 rsfpLhmjWwFTCUTuaFGE5FPWPStB+2FArqD7V67ZJnXCmNZvB31z4+V1BMt89+omtMbXZ0Q6IP1
 SR3Mvna17OiCwlbTqnuLhEy3tCUEGH8x6xWaN29Ls4VU9Of6GIgVzNIyXXJo47Zp5IKjuRAnCze
 YfTrSLLuwhS3YMQJs53szw6N3u2NFGc3WH2alKutIqM8TQhattZPR1begQpSogTQbdmmRWD/8Mk
 9GIHiB8JUyhZJsC1FNS3wGuD8J8A+B7w+VvGx40tav2IuGixiP6sQrX/SSiY3ytxOjvvIYOzKw5
 sN6Xl17PgKznP7tWNrA==
X-Proofpoint-GUID: 1RzCWz-TV1uafwJSytINY2-_jFMeW1eI
X-Proofpoint-ORIG-GUID: 1RzCWz-TV1uafwJSytINY2-_jFMeW1eI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX/zRCux0oBxyc
 oZ3mnBiF3YpXkGNx5mDoC5COQ7UNvuVge1lQnDe1YSwLpbS3Ey0o8AMRSffrnaVCe6Iei2a09i7
 u75fzIYdwdiyCia4ovgtL6YxVtvoYH8=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f46 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=EFuMvbKUvVKM3XI4v2oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. The
LPAE tables this driver hardcodes always have the access flag checked
(SCTLR.AFE has no effect with TTBCR.EAE set), so the display and GPU
instances on the APQ8074 dragonboard fault on their first fetch. Only
the short-descriptor format allows the check to be turned off. The
downstream kernel only ever used the short-descriptor format on
MSM8974; its LPAE support was reserved for the newer APQ8084 IP / TZ
revision.

Introduce a per-instance configuration structure, selected through
the of_device_id match data, carrying a pagetable format field. For the
ARM_V7S format, program the ASID through CONTEXTIDR instead of the
TTBR0 ASID field, reuse the MAIR register offsets for PRRR/NMRR and
restrict the output address size to 32 bits. No instance sets a
configuration yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig               |  1 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 49 ++++++++++++++++++++++++++-------
 2 files changed, 40 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 9a7bebe16f39..97d230fcabf8 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -141,6 +141,7 @@ config QCOM_IOMMU
 	select QCOM_SCM
 	select IOMMU_API
 	select IOMMU_IO_PGTABLE_LPAE
+	select IOMMU_IO_PGTABLE_ARMV7S
 	select ARM_DMA_USE_IOMMU
 	help
 	  Support for IOMMU on certain Qualcomm SoCs.
diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2baca66ffc20..799a2c712d9d 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -44,10 +44,16 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+/* Per-instance configuration, absent on msm8916-style instances */
+struct qcom_iommu_cfg {
+	enum io_pgtable_fmt		 fmt;
+};
+
 struct qcom_iommu_dev {
 	/* IOMMU core code handle */
 	struct iommu_device	 iommu;
 	struct device		*dev;
+	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
@@ -55,6 +61,11 @@ struct qcom_iommu_dev {
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
+static enum io_pgtable_fmt qcom_iommu_pgtbl_fmt(struct qcom_iommu_dev *qcom_iommu)
+{
+	return qcom_iommu->cfg ? qcom_iommu->cfg->fmt : ARM_32_LPAE_S1;
+}
+
 struct qcom_iommu_ctx {
 	struct device		*dev;
 	void __iomem		*base;
@@ -66,6 +77,7 @@ struct qcom_iommu_ctx {
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
+	u32			 contextidr;
 	u32			 sctlr;
 };
 
@@ -245,8 +257,11 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
 	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
 
-	/* TCR */
-	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	/* TCR; the v7s ASID lives in CONTEXTIDR instead of TTBR0 */
+	if (qcom_iommu_pgtbl_fmt(qcom_iommu) == ARM_V7S)
+		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
+	else
+		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
 	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
 
 	/* MAIRs (stage-1 only) */
@@ -265,6 +280,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	enum io_pgtable_fmt fmt;
 	int i, ret = 0;
 	u32 reg;
 
@@ -272,10 +288,12 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	if (qcom_domain->iommu)
 		goto out_unlock;
 
+	fmt = qcom_iommu_pgtbl_fmt(qcom_iommu);
+
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
 		.ias		= 32,
-		.oas		= 40,
+		.oas		= fmt == ARM_V7S ? 32 : 40,
 		.tlb		= &qcom_flush_ops,
 		.iommu_dev	= qcom_iommu->dev,
 	};
@@ -283,7 +301,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, qcom_domain);
 	if (!pgtbl_ops) {
 		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
 		ret = -ENOMEM;
@@ -311,12 +329,22 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
-		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
-		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
-		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
-		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		if (fmt == ARM_V7S) {
+			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
+			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
+			ctx->tcr[1] = 0;
+			/* PRRR/NMRR share the MAIR0/MAIR1 offsets */
+			ctx->mair[0] = pgtbl_cfg.arm_v7s_cfg.prrr;
+			ctx->mair[1] = pgtbl_cfg.arm_v7s_cfg.nmrr;
+			ctx->contextidr = ctx->asid;
+		} else {
+			ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+				     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+			ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+			ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+			ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+			ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		}
 
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
@@ -851,6 +879,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
 	qcom_iommu->dev = dev;
+	qcom_iommu->cfg = of_device_get_match_data(dev);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.47.3

