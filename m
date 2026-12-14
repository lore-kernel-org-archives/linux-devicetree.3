Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245180;
	b=S5bhgeuJs4QPiDVfUCTXq578Y85MYKnfIdropl4/lYD+srWoJw9HNl0wQu03w/gFeaJO
	 3p2wd1dnL7S4yzKjGSLBNVEOiKiBcVNXhFsD5YC6u2KwP8a3FblmvEJvR3YIw5wV24Pe+
	 d9o+SooRUIVwgSOp8TRfF78qDGLKI/SEDM0UCIO85HRuipADq9EGU65n1o79bF06lYMfy
	 Tp7aXiJujcyf89WDxvzpGFbCMiq57E+QAdOGny8x7sgZoQVePfJl79hBYMmo4Rzlx1u+t
	 1BAj6tW0/JeNXlJc2HF5RVWcT8oTwjKYjfu188hebZNwpd4s7CTVL8GKqtfa9Qs/Ahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
	b=3hk+YPuzvfbnsm8eSDFn+avVfmnBm8KeMBrpM77Utf9pIF2P4byeEv9M5kTk6FzJQ+Ms
	 zGq3h0BsTQvgdHVJULvKB5ovhXg3lnUMSUSLgpx3RsWyiqfr/jx0o3oGS7okihhx98Vo8
	 guNb2tbA+4UaKw5H1FOFa6wrvVk4Rqi/GftBYeb2tp8kNXae/EJDHSCVYrS9p+WGw9nJN
	 dzZUEr5VJsB+xCvBgmuWReulS+2XUtlHHc9B0rNm/Iz3phSqPUzE+O8kXxDu9ZxcQf97y
	 uKkAnn/2WbN5i5g+uLAr5uZJjDkcXwLZR7BWbRmshDXUjGnukMZnRNCBgwVckJ2zfuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CplfY+Ae;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOCZbOrX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC15060A2635
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC15060A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CplfY+Ae;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOCZbOrX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh8Fx3848948
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=; b=CplfY+Aeb6NiTyCf
	7FnWupYtupCapJu+vWq91/WmIbPliPwOUSqiUcnlJyLj86E6EzNUgb9BAEUS2CQF
	5r0BivVeHPspEDrI9Ewda10fyYs44lWAw+Djh2qUEMeQH0TfmOfWP2WVgpq2H4YU
	HeOTbzchpfc2Xg3C288PEBZ47OpEMyjBQ/6Wdd77ixZ4FJWrFLlRzZe3knSZZM0r
	YBiuCZIRFUBG/bk2FU2s1llgzJ7OPjn1MuqquyXjXpTzjIzRIV9CPPL1hJhvbbNT
	JW0otS2YAU/QJS+afCGtYeh3cvUiFq6xf6mhh1N0orgIJOE0ZpIXC4wM8Dq4bML8
	NLYL1Q==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg3q4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:16 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so2998598a12.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245176; x=1797849976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=dOCZbOrXomxdMm2+xDi+HKr+HJin1reTmd/uePFOCNo4i2M8nO3el4Mp9QkmEBZXFq
         /mbWw1QUnJpAwPo7zJ2ljY9WJmYdpdb27kFOdZa65BMb2dDolU1mi0TWSDaiVAJHcZOB
         KFiYXw730dXXCnx3DE/v2rwaIYxy5osvELD+LB1EL9gXkvUvAEUXAElrnz7jMrq47ofS
         NVe/GEriGmSgX37f2vrzax8Q8o+VC6eBhaM90+zIGSWURfuhP4u15oGLykDxrrzkr2cX
         R9W4eDWhrmh0p7SgBkKRvsAud2h6uVGADuiM3lVKrUyyaSpHpc/juXAdm535piZqYwL/
         plgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245176; x=1797849976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=GKq7nOJTyZtEBeLZfkI5YaoKgEe+ymQNbjXBSbSEpwXDpX3GW//64IM3uLZ58Pg65Q
         +jBx6XoR/k8uI8cqzGz4OXddYMHb4CdQcs55oyzOby1tU1VNHyk8JKVlsAHmu9DMHK9T
         053Pct+SWB0H2xYIFZ5kvRP/uQJrm98YaIb3TXx954FISMu+d1rUPoyWaSzHUl07Twbf
         17XPg1qxHmjYEqKJaGSVpP8j6aj7VTENfl0tQ4fwuBFrCljbCBanpIHgn38/J7bjpdnW
         pbXnjsHRSrBAtfZ7EVwwDVdUlLGbQ/Oji1dtqZiDDD+ztvQ7HCuG8tTzqRiBcLp53vcD
         iNig==
X-Forwarded-Encrypted: i=1; AL+hErGv8lIkvIvScYXE2Neo1P2tDbBZVUJ7ovzv6sBuJse6yLFe3KzdTypVbK8B45dxwpxF1wIzLdBTF5U/@vger.kernel.org
X-Gm-Message-State: AB4q+uElurpD56JFsTTANmtn24LSm8GGayD7PkWDBFa8QDFgRPbmA+Ks
	H/fS5qu2JVLz4q9Qtj8Ovy/78k1Knf5e/aHyfAE/1S2rEYwpC9cNet1JzEx+x0tF/0w+Eq5/K83
	DaxKhtw/mtF3zOL8fjNFw+r03befu+NcSnFh4jlJarQHfveT5Zakf56ZY4MzIvRzL
X-Gm-Gg: AZFdTZfQmdxU5zQ05seJOu2mE9d7lMb73DKiQ5q232ueHb+Idqwl+bMKOBSaHKHeAXb
	G+x4YFCan2ejBApmvVB5f6B4BfHfBxeQjmp/DgDb+wuc+1pvyA2dMCO3GI2oKc7pdexZm/cB2BZ
	MEL+ARw4ixlu7b0QM400umiuteh1L/LffzPBNktGd0t+dLjya9zxng9qaiPxq4P7ISuUgZ0C053
	lbkI3n5TnwueXyUl4dg1DNhtTRBDWSHrZ89t16XjnyE5Z8RkQuo6SG4VJi+cZhPSw+9Dx9b/fpT
	jddX2hZu4cp2pJRvTP72L22uqaALmhEtoNm6P9CMkXW1YGJJIFhEOHGxB5Ok2QUzdArB41ETnZ2
	MLjGKYAnHsc7f/6zbH82L9ngAHzXf6gEbs4A5TOWnZMCJMh6cbnOIFqS3s2ys/eHihOdcs6NgHO
	j7pQ4iTpG9NpJOTOxKwCcMkalgV+mCPR+ZxXc3Fwf9DhwLp+YCtQ==
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945285637.56.1797245176158;
        Mon, 14 Dec 2026 02:46:16 -0800 (PST)
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945261637.56.1797245175588;
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:31 +0800
Subject: [PATCH v25 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-5-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=92wtjCsZdG5gNs/9XmoXP9YUor3OE/tpzc4V04CPpac=;
 b=Cya5AkTsjjzX4toDMPISvxe5T7BUYi4ar8k1+pteV29pCjCMyzALw9O2dQxpCEdPqzQB0g5aX
 387dKitYXibDB+7QUXTXGNgjhFHhr9enimbww2GKhH4Kk/F2v3M79/U
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: D7uE_uXRo6pUUme0Wn6TvPNuuVpfcnrG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX5hp0qRwO1G3K
 /G26b1prbbAudpKKplTO5bW3NqEdUagaQeAAGAsO849jtPsc3uNX01lq5gvNNBsTqmV+E30NtiM
 Kbf4AVLgDRh4EqUz9fQuWZ9wu4e/H2NVZq6wJOZyfddB/Itzfx6wYoznovxzKU6+RVFhA6p4IqX
 TjLROQcUCM2v6maV6QxXEWMDsLob2iI9Mo8UJNtq6/S6+Ifxtc0MRi06r21i3rEsslh5eLdIX7d
 Cpm0LUGJ3/IUhG6pB8syv6dET5ZErxXiyVgBA7T4OAoeVtkzveccUqBdPP2QrgaFQgQT8TTZiUb
 A6yKYr3cDQa1MLqNzauv6u0s0IjlRdfxTI2D1L2hCLaF7N46zjdW6E+tVNviCQCO8ubDJvUEWVx
 szyOGq4TwtvKl+M8ya/ivR54KFhkn1jfodvK4OLHJe0MP1sg3kkYY2+nV1Ci9NIjNiXIBqkr+Mx
 hNpDJ1quCNljSlkt8IA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fc8f9 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: D7uE_uXRo6pUUme0Wn6TvPNuuVpfcnrG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX9WndGoy9ks9I
 HDnVOTlun9M5Fkf/KOPV08Hqzy8+kXndxkESt/Mu9ASo3iYcL8V+OVFmANUc593GjGAiH4kOKNa
 uh52K+Txa2YRlYBMXPcafrb9Vvn89Ls=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 774f02898545..0e9870906386 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1

