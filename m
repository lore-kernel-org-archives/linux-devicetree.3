Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205652;
	b=DMm9A1cMjlxzKbnN5hpXG++DvBGkernls05T/nNJF7iQMEnMItFHXvWIj0vUvhv0XaNl
	 4cOrrm6AHSE3GKr/wc79K7viaVami6bvygIzmDPyio0duAGOv34gruedyYMsfmx8FhqBe
	 KiotojSUMpK4YNpsW8jIoJvjZbe76OGkjWReqqu6gLXQL6HuKLLZKAhgGDpKBoeStHkjF
	 vmPCDDphi2jxHI7NYSPQVKeO+SoNbSA5rn4rv+29NUjNH+/1QT8/K4iB8kKN/Vsp+5tIC
	 14UOuxC1fQrBg83WVDqrLJVcjthA99t8r4Nra4Efz1j2WAhkC76EjAsAKmUFMQgh7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
	b=txcFHK5qVFd9o+QKpmrXa8X7290uFflzn006XdA23MYMfFhmrKTKt0pBL+7Ofa2ZyA1s
	 u381tv4wQD1un9gYM7fVTCnBCGDTIxDt5GiWplpHwxsA1lP96/vaMaGbDb9jweGqHnEhx
	 yGlyYVls1fSvORHo7x+v4GXb51BcOP127lAcQDu0cHStztaZvAHYieIuTi+BgIBAp0nMw
	 mzChFftlmcKjR/3tsn2AFn1os7wzxHpS9A4W3hD9OFvL8hd4x2C3sppscX0m23i5RwJvs
	 lpPpyTA/iWUH7pmi0h0PpekCy6lMel7Q21JlI1XNcXZdOS6Bqmayiqi7SZMCuKvtIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irIp17Of;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HuOaujwG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C43606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C43606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irIp17Of;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HuOaujwG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p97X018893
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=; b=irIp17OfV5TfK5Ag
	nT8YyT4os1dVtH3lP+PulltTOXA1LB1TSlSHt0iV9atE4E2uBnbxy1lEnusheoxS
	HQGLyEsGz3EaC1kkOYGqu29dC3Jl8JkUqZrWTLsEMwA74himkEgrEGRCgUsrWk2O
	tYM2W27vnihuGpFuQ/y5hUhS2B6bz7mh6DG0/zjj6Xk1UHPVmjITAMvsmKwvGnAC
	My+HhTf6d02RWujcDuvilZId4Q+TXzflM+fXkAnI0HLWvkcU8C7mZYzI6ZD216up
	q/eepm45sBLkKYu4tLHdnjs7omUT4OWv2+xzWuHeT4H1e8AEOD+T8CgSJeO0H19N
	4XC1Iw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0ax1q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:51 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213237a52eso202403526d6.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205651; x=1796810451; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=HuOaujwG3Z5Tb+a6dVXo4ooNiBRDf/+q6NLf25vJbWZF9An18dUnNxfNx4RbmKIydN
         0ixCp/8zehPeJRyR66dhTFCqsp4RZ69uAZF/RYZWjpcjO+wUwpfAiJ0C910Hwn/tFMgq
         RoLr8bm0/IZ3Xpo8xd//pUkvMApnG4HIHxkeiaPV2ZWUY6BHH41uGGt4dqNwlbli7ABv
         BUiSKy0KiKnAvcd7Soxbd7GiC8IYfoZ2dQyLKyQVJArfvLJCYF/48P+pBmD6C9+LVu14
         JLH3dQePKt3JejmqGS11BdKugKWC6W55nJNfci4a7hwc7FqWJD646qwEMF6dvxEMEpKd
         3Xtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205651; x=1796810451;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=JZ7TSk5onP61uOYZ5zrbOqpGPfwO6ij4L/5aneg0ppQIZntZGS7pcUBOCxDXtbAh3h
         sGEA39gnKBQ6lY+bqW6XUTwY/e1uUbc1sq2Jzx5gIPmKe0l4jdq6JlOummpiM4ctvSM4
         gwcd9MJDZ8MK0AHY/6htr1FEta9BPV2QVgOj572/23HjuIbi4hTlxwK+PVYw1ymA+DWr
         4UEBIFJPMJE43DEbsQ5Bn+uqFpNK9aap+2BZ/Iv/R4TyIqT9CjNPd2ShJUyuBXBh6Ehh
         7lRJJWpI5oIpHC8L/RQKh1WIr7WW8WiQ2hco0RI6z/Q4z9B+g/ZIJXUNamyvNQUiI5Ak
         Rz2g==
X-Forwarded-Encrypted: i=1; AL+hErHltXdN+WfuAbPU8q/BSDJ5nY/OLgjQxAuaX+pq8xuXFaMJs/nUYnhv4qvgiwIX1SqxLW/t1KZ4FBHn@vger.kernel.org
X-Gm-Message-State: APuU4Z/cb1xHpeWooKk4c4BDTXr65vEdOB/t8PWNM8dLYKe4ujOtIIPy
	Du2FxWUtNGFAp7fTWyU4sA4iMtoAdPYKlni9JAzUkabnXGDtOWwPznCCH6EqZrtX8GffQfrbGXn
	iWrq0CiNdsJfr7xj76blfTMJ2gDmx8sQkO7CHE6QH6A7U3ZXMSafjwcyxFMDXiarn
X-Gm-Gg: AZFdTZfY06OJWDJwXjkUPc+gu+i/j5i4OglhcwwUS7WHlTupg9vdsEAqW0KpIlMzP98
	4kvP98ENXVQHg8iAUKvPHn4rZra4aoG2hnwthpyx48yuly0SMhZJAeJKH9hfyOAQmKXZAPwyCbT
	mkwJTLTmnKjGF82pke1Hs3wvTJdSgBSz17pw0XcQhIlG1H1xGck9zR5PxG2dzm1CnXjUaYwT0pk
	hMWQXYtXsMNhGI/nQvO6MIvD7XAaajlme3vBSxQ86uOJX4+qty1psFlK5xBqidOOQyb/guU0kON
	IlcU/JCvJlRgfUb1ssj+fokGRva2kv/u0Kluw6IALRSXf0j/c13EoRX/Q8pEHWIXaJICtPxj/My
	BFABGxoiOKUtrwX0mCqcUGtlyK6ccY178yCc6nqc/gVd+RbKINkyzGxW6CDLXdwXOdiW+iImTv4
	SgU2tVev21gV6g2QTBhmKU410W/NrZbACv8vK3/A/Qlw==
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778173196d6.0.1796205650470;
        Wed, 02 Dec 2026 02:00:50 -0800 (PST)
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778171776d6.0.1796205649774;
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:38 +0800
Subject: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2844;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=25Y6GEh2QvCgTg+Uu6wDnjY2aCdq/87bTVSwBB0N9eE=;
 b=o8Pq/dOipX9GaqzUyK+wimxDYTB/LJWdEFlI/N4mDtsULUQdXuVUGxEzmcSDYqm7+E6nwoR7L
 eXIlqe+rV2IAXR4fFVAaY/5uiMnEsivBn9j1QkWaH99eKzB9u+5+7z/
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0NomaUo5/epK
 P0uWZa7x5HwCQwiZdbm+1q/UQD6kdeIfDP9TFY+Rf+umBsq54oAEV5WR+T8dNe9gd/BTBjOTBvs
 mgnQOVlc7gxAifP3QP+vsQN6zsGCuMTL4bIcP8MSXR49M/mNj1JMX6TPhn9nxI9VPUGB/xOA/N3
 /afk85+T8iwuhzNA0ZrCykp8OcjBvrRDIRUwwqm1wbdGnFdGSLulyGkbXUWwKwm5MCO+tZSgyJo
 7Fh+IrrGD7GUvTTxEQJ2E8uqkCjar1ShjUfnIHPaALOfIynpWRSMZmbrGePHPamEufy19cyg+n0
 u+RNzzPjW4xKT9zgh1L0e0wdKbobMBAHJAqjP+L+lyfYSy+khWsU1urxB+st3eCXoX7PNWcbAxg
 tjgse24JJrSNa9Dz0SnV3+K84+iSkA6B1saz60ruxFZlrVqPbWQhRME6n7EFF5PvxsYFDXWGMFa
 wTMB5xvVX7d0lEgVH+g==
X-Proofpoint-GUID: dQL3iwMo_Zf2gmBJA26vyYtjsr4_MDHt
X-Proofpoint-ORIG-GUID: dQL3iwMo_Zf2gmBJA26vyYtjsr4_MDHt
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fec53 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=phh4jVAsEd3m1Lm_wzAA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9De6dU4DcwvM
 1X31uHsNivnNcSGTEE5md7HMiH7fHXy0MpYcxTIDL4uayySRBkdVZppijtneQlv+WSDvAbU1LzP
 9StXIilsqz2NyP9EWnEgpMC0k9tKyHU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add support for SM8750 in the camss driver. Add high level resource
information along with the bus bandwidth votes. Module level detailed
resource information will be enumerated in the following patches of the
series.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af447855633e5dd46a39de9c 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[] = {
 	},
 };
 
+static const struct resources_icc icc_res_sm8750[] = {
+	{
+		.name = "ahb",
+		.icc_bw_tbl.avg = 150000,
+		.icc_bw_tbl.peak = 300000,
+	},
+	/* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
+	{
+		.name = "hf_mnoc",
+		.icc_bw_tbl.avg = 471860,
+		.icc_bw_tbl.peak = 925857,
+	},
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resources = {
 	.vfe_num = ARRAY_SIZE(vfe_res_sm8650),
 };
 
+static const struct camss_resources sm8750_resources = {
+	.version = CAMSS_8750,
+	.pd_name = "top",
+	.icc_res = icc_res_sm8750,
+	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
+	.csiphy_num = 6,
+};
+
 static const struct camss_resources x1e80100_resources = {
 	.version = CAMSS_X1E80100,
 	.pd_name = "top",
@@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] = {
 	{ .compatible = "qcom,sm8250-camss", .data = &sm8250_resources },
 	{ .compatible = "qcom,sm8550-camss", .data = &sm8550_resources },
 	{ .compatible = "qcom,sm8650-camss", .data = &sm8650_resources },
+	{ .compatible = "qcom,sm8750-camss", .data = &sm8750_resources },
 	{ .compatible = "qcom,x1e80100-camss", .data = &x1e80100_resources },
 	{ .compatible = "qcom,x1p42100-camss", .data = &x1p42100_resources },
 	{ .compatible = "qcom,glymur-camss", .data = &x1e80100_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aaa16ae154ae99e94 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -96,6 +96,7 @@ enum camss_version {
 	CAMSS_845,
 	CAMSS_8550,
 	CAMSS_8650,
+	CAMSS_8750,
 	CAMSS_8775P,
 	CAMSS_KAANAPALI,
 	CAMSS_X1E80100,

-- 
2.34.1

