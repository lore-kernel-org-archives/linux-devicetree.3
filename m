Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693015;
	b=kuOh79lP4ftdarqRpf0veFzsB+BfEuZfjYI1dPKly1ysR7vbtO5341r4ebJcutbHaijY
	 fLRCLMgxYuCBkGHxj2eeTNux6Rblwlx9LqujKjK8E7TZr67HrsNfmDh1qGe84RljNMmZN
	 XLWHPH3yRUaRzizOWDQ1V1T3Zx82Lwbwi4od9ynVHyJftCEsmWqLw2m1LUsXSpbBbXYCF
	 3Y2Z1u0oubdyEQESZa8wS6e56liAiNL+rwYONP8/aBRObyfmcacW30MXmLCF4OP31V6vE
	 bN6DspZ5XJL+XjwvUvuL17vczjMK2+bcOjkxjB2KFkYw8etge7O6vwWK280oWeame1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
	b=qSsvzJ4B7Jp1I6KOLs2rVRTxeXWRuecyUOZR3hnFNzEDp81i+T3XfDCUpHyke58cd3rr
	 j78uFSgSeGu/2TPLQoZZc7oyOfll2exGxwlE6fMC2Q4A7XnmAL9lml/GD68WtkGmJTnZk
	 RWj1LI/IVN+4fKiejlVR5jw4R48LiDzQu6987XnSxZO+5vymkqEx/YWq/sYSMuj8iz6QR
	 f5EH5WuHd3tmpqqTXZfl8th1v7DRoXK5z4taTIlv10yi3fpQol9iRs9jKyhdo3aMCkOPi
	 0CTMvkiIid9R3lh1YwKvahU9pW3xdVgbSzot4Y4l5/Voy4dR5fqIcGuCOfxvudO0wjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kycTmtQZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDa2wrZg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91DD606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kycTmtQZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDa2wrZg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26NIM3854680
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:56:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=; b=kycTmtQZ1KlOEz6l
	Eaq+w1lD6fMHdvH0VVsNrf2toCa4d7F4zL/LJH+1G27WtnxduQLS7z1nDEEZAV3E
	0g0pDMkb+CAcf74e1NGvs0I9Z7e6FjpSWbng4jgNIus3JrnUOGUpU8UQYmAHFTpd
	sLCvzJoGNczQdqkwSTixnlgdLpADflWO9UpvCufFNDuEQLCaretEsKUCuA4mYWl4
	yb1CVNwCwGq7Ke6eVYZjteQTIZ/q6TiWTpKF8ptqduwshve+h2kUqqaXtRYj/Qzg
	UPLKDHG2MhVeAnPwuXzu2O9nYTfKZtPWazSeM/hrWZFxVmTzpHxH3nSOuSU1t1qH
	4g1NCg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx8vad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:56:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bd1222a0aeso165512a91.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693013; x=1799297813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
        b=KDa2wrZgRFGxoynuvcUyJaO6dbprgMO5KACLLPNECnAiZT9zSSBK+YeAqHzQv/ET4U
         EUr9vH+f5yD6Ix0e1jLYwk2FuWlbxX9FlOrq+QnE9ZkUp9dj5McIvAJuYaVOHjIbyHCj
         W4AyebfQvRcKiEEEEUXqdmt47t332hLSPs5C0PAccVJCM3lqjvDRomPyJWOWSATW2N3Z
         YvBqj1CmyRk9B2hsBsAzYjnXulAIyPE6P9xXW8DWW41dLzemY62m4GrVKbWbqb0zG5fC
         mUuIEOfwJnJWjYgcRYenjcaElJZwbQiUzQlkybzDGjG8B3Cn3U6OK+PpUfQjya4ksFK2
         1Lhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693013; x=1799297813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
        b=f2DHsDwYpkxBB411ISk5XDQq13o67mXi94YyXbGEt4m4kPkD0cW9xm/WMpWt4mfezC
         TmlCycLM/oFXvw0ZbbjHok5vTSg+O75KLtmID+/9bNDldwSU8/neyYcyXgrMn++5Iknl
         sW1WtfeLlWbnNxjIpkY10xKa7tolNXlaM7tNkKb8YD/FztGtDvIVS78T/zEAesstbHb5
         woBqVn/oWAhE+Io5juASgigBA6v8m4ydMoPEH9lvPwoR79aMYuVqtzAWbywnTlwX+1qi
         UUHH3+RuiyufOwwmpP1xggNiD7jkXkEtxLIYs1uh6vf7oV1RQT1iMHryGm+a+YPN2luu
         dCKA==
X-Forwarded-Encrypted: i=1; AL+hErGATh/RSzZNHVMxrkQO27T6zLVT3upsqUB2xYVpi1iOyIr6mn+0+OPSng6F/AC6sUkQpUdOannHCmH2@vger.kernel.org
X-Gm-Message-State: AB4q+uGdOKhLOiLvi0AkfAG2+YqAfMxAUMfDg95tc6CIEyJx9Sv8uhFF
	AtTraZntodnf4sHv+duxeY5eHYNnR6wCBj6v+IZZORkg7aacvwp2qH1fDtN052t2PLqhzykaZQ9
	1qhf5XKNWgTJSI5vL6qHk1FqXiMjVo58xio3q+PRgDl9zl41Czk05SqTQ4bcp5AsP
X-Gm-Gg: AZFdTZes6wrEGV2A/1jGs4Ylt2RNYMSGJQ06a4v85mpUp/PwENOGE97qcNJp/5c0tu4
	qCAoJkJjE5mSqYJfwJK5gpHwBRYgAHRQD6wErXHKmnwzkEToSjcJRlivYpMyW0ToxHWOWgBsQeF
	hpB7003Vf0M0xbS99Sr+KnCsOMB1CgvAcpjwu/MGgfaT6BcUBOPLtIwGB2DBUYGHz3670AV7fDE
	LY2XGuc5X1QqXKcE2n6dSolA6CKZAVbtI6J+EbX339o3pbOK84fxzPCswVbrRV0iYY18FHquXaK
	5+s7SxMb/lOSumEaQAJVXlWs8wvCdVGqUfLbmcnTRTkuHDfE7T7/WmF6oMeXqT5wrDVyTUiWkUb
	TOFZfU1u2nKwF0AV1HrslX72LCWlbCq2bxeZN4kJY3Ugjy4gBUidBYSVbsgQy1JlRYImlMbUjGG
	P2Bun/bDst
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id 98e67ed59e1d1-3bbbb49aeacmr20877453a91.47.1798693012793;
        Wed, 30 Dec 2026 20:56:52 -0800 (PST)
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id 98e67ed59e1d1-3bbbb49aeacmr20877434a91.47.1798693012308;
        Wed, 30 Dec 2026 20:56:52 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:56:52 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:24 +0530
Subject: [PATCH 02/10] drm/msm/adreno: Add a quirk to identify the
 secondary GPU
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
Message-Id: <20261231-nord-gpu-2-v1-2-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=942;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=IS2wcI5Hdu8j9tcxAP9lk8lfXnIQQVWvWdKPZPjylXA=;
 b=ZoNEjfm8fHhr62Tzbs5lQ+HzXuL/i2w/PUZWd64afn3LJggA0H0q5D5M5q4NHMxLWObzNdT4N
 Hi6wKR1iXT7A5XubxCo4Jad2OI3gBDBGKnkJ9l+wnjIkubxX0zvr9ZA
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: yyh71XfrKeZ4cKkdvljj4N5k17l3dTBt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX4BRJsDkMc9js
 7EVz61CLr25OX1AwkMnW36UWnYKOOPFIIPZmHq0vnXwzbyXw3LTLBW9RcXQViyDhLyzXIsmD/tb
 AspX5UaG53jNGix3TqDH0ixZiHGLvV8S8yXHrUwFL/9xSWemYJL222L8iswmZtMlLXf8sRFyxgz
 PiyTgbTW45tRIZvgUI+oofqT1QPYtXPBw1XaPVTURYZuYLojEb6BHkfldszhdlTr0oOaJFlFeib
 7HRZifEVPa6mSH5bsT+a67NWZeZxkgNyVU9gBj7+XGMuMtRx+WdQ0H9ukNFT6dJYWCh7g4JT5Ek
 7ZisOXbEnZhzhKpi2wV5Z+sTOmzdIJtl/YEMirhEAJgrJAKmMbsQImrELcXFdEss/jYYZzisGYo
 r1cxmWYd3zKLTfVFZN4hoH1mEePYltPg+zd81CvJAcaj/0GcSN/H3DfeWGMgCnBJNl4W7yh3jha
 qaa8RS7rV/sYBdTd77g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX2ecHf1ePJmpi
 4T8iOrPQ6wdqKUqet2KPRpGV4ZCe2qrVVJgb7SXBQ6nRc9YIELB8xmSaYnHs8ddGgmaVBY2wJTx
 I3anMBbE74cwYt+n8Hm2ep6S5CuPaew=
X-Proofpoint-ORIG-GUID: yyh71XfrKeZ4cKkdvljj4N5k17l3dTBt
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b35e095 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IIenXdp_Hmooo1PE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=NjmM6LbgiZ1afzjyJp8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

On a SoC with 2 GPUs, the secondary GPU can need different resources
than the first one. Add ADRENO_QUIRK_SECONDARY_GPU so that the catalog
can mark it and the driver can tell it apart.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 51fbce50e2a3..3f007eaff9cf 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -64,6 +64,7 @@ enum adreno_family {
 #define ADRENO_QUIRK_4GB_VA			BIT(6)
 #define ADRENO_QUIRK_IFPC			BIT(7)
 #define ADRENO_QUIRK_SOFTFUSE			BIT(8)
+#define ADRENO_QUIRK_SECONDARY_GPU		BIT(9)
 
 /* Helper for formating the chip_id in the way that userspace tools like
  * crashdec expect.

-- 
2.55.0

