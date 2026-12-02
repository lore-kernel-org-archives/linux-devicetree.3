Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205660;
	b=QTyvTWDoUxQdGSparv/HQpBKNfZ/8i84ABXDSW2dCXunkUKLZrUEQjpvyPDyLRYkJwPx
	 60FMy/PETMu3xRYKkDaERXAS9kU/GJh+MfwbwFRR95Ws43S7+W/N/3SnR8kewa96SwMCH
	 /RaMENKfcoemTxLinggNvbw3tgsDO36SQ7Mo8obc1z97BEcGtgsRtygeZFVFoPqdAIQtm
	 SbnEgM0DFQ3ydjoyp6ZaFkQb8I7S5TYhxy/NdcKGS5I63qzTuZwSqqKCaboO0EAU8Gtau
	 bzTaYb+KykEBdqKcMW6x7dP3/D3hFGtG9SuGsRyMfe6qSRwn/YOc90NDZAKB8o9ipFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
	b=iCmKp0p1qY7ek7OakkLHQUqMKBMEbXc/S1wzi5PRHALbfCe8WVmnrNZLzotHyjQatFRM
	 DEHXefo01ozyAMbqIhD20ZBliCg6XK3zO5cngQBW2DVo+vQZLntTo4nU8Q4+2zA7hPMNX
	 vrsbGBc9l51RGrrgbfJbZWhmIkwsxK7ggqRqd2y8ijeYPT1ZXEFmxQQjJUUje6CNY/niZ
	 ukzvVolm4VZui3fky+QvVWN9ZryFPACcikzQHMGHs10w4HbGelSGB5Mfm7lOgr6mcbPoD
	 VDvO/vDtKLKa6v+vlym8Kvt9/vL85ObDtDyXblkpEo+55UWFUZD56ICpBb6AfXdJb2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A500606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A500606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAvb3684801
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=; b=AhTD+9FD7SjNvFln
	tsZ6jR3dokCloYNCqb1wy4OKdTfEL2Ptsc4poaBsGv4Fz4iM8b+oANZ2jP88/2wJ
	6IAuPPRCQBpV6idAZqOR2/XOcWTCuwfhvQmmCUTRvkJChcrAkjJb5uVipw6EpVw7
	GmwzLh4ikR2Np4HKSyhq3gH+PqHB4g/xReEmMIKyIIq69bPP71X2bCbG6g5pzU7U
	T0CpmYPBRO5sTfjjvKkBfV0WjnjOQNukP+51X004XyCW7B8YoTN4nlwLmTvTf2f0
	8JNdj6EerH59Ac0cLxt3o+qLiAihaYKl6tHLNUWpN2bmsfTBYbJnf+hD+CHDVXV9
	P57qAQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b099-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363b06bcb2so243655551cf.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205658; x=1796810458; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=fXVQaR52FnXqh/jGfQX3jLO1iE01soBx/XuyJtasDZpC8SdWfzruku800gjOpRrgLG
         mKEjdOuAW8UFwrcUGLnjXjN9uuIzJD2hMgd4zyfN36Q69hVXOddA4BQRlf9NdD8WqwVS
         adSn4jjf1lcW1LsO6jttL+/MmsaXGVBoHuy0Cxyg4N3pozgmuPuSIKp1RjeEgfT6URMi
         FeovzHe8kH6jwgtksGfaiyXftOU84dz0VQYKMMWVU6RLzJ0iJ6FjWV/PtUhEyuwL/vUA
         eBj5yel9LElhIyWHpX2aqDY/iOC1/jtZC9Wngj7dHClEBzyhHHn7VB9aoDxhs4Oj5Eyf
         q7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205658; x=1796810458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=wviv5L/UdWyLImOq8STa1e6lKuyqajai1wXGsIAafk4Mxr5fSoo4YXb2rJZnU6KKZL
         wEMIKNhnAmAU2pf7QlCyDHfY8GfpSnNILawS4T5KvMz9ClAquenLeQtcED8DgvXs5Mgr
         BnIpAmvcHtiCUXJtgZI5LxnjlRzxzw91/F1DLS4pdBwpI7H53CG5UEOxIw+Qsm9ZKUpK
         SE4MnnerJMoy4yuul9WGOD6ic7Qa0zffQaUVp0TNCCRUJ9VIC8fST0yz0mOSUPJ8tncJ
         +/kcjwy0jrIMHUK7dPZfBomc7ClZHsqb86DlxghJIRTkQAGhzOziEYkkZQL5G6i+s7hv
         Qytw==
X-Forwarded-Encrypted: i=1; AL+hErEsG/roeuJr3ntlcvDAzGayGpKVC13yk+aYOBbUpEkn2yMrSmP5E0PVXFXg6IENMYphIj8NKJNerLae@vger.kernel.org
X-Gm-Message-State: APuU4Z/CnMmEtp4MIFNTSZOlcRqQL0KmkBw6w15kR4EmbjaYO4rUPYyi
	gy557rei7Cf5MIFzznu22zmylrH5HLlmG9NDWhxzYCfeS61SgJC0AKOa9jqR2v0Mh7d4RNHTfcg
	kw930ddIOrW7jcZr+AZjQ/NePV2tPC7HYDOSH31SI/l1RasgnLXA/dEvPXtfg1KvT
X-Gm-Gg: AZFdTZe9EhH91VeqqB3EsZYfi1Ztt+3zHVGYbn0wl9zG9FzZ/bsYKh9/ZNo+kIZhPgQ
	K5B51JWL/SH0oSeF4pW6gvdYpxhNf+IXsyL0JC+RGMeCbv3m67H0kLRbxD3iFwmOBA6ctD2cIyN
	iIwgHv7NT/OrAq/8+wg0lKAantqn5e87T+OBRCW5wGzfDhWMWJBQvnF7x0/JTHiG0PIcT9guPmX
	kHJaxFFund8UcbAKtD/WOWGnUCxaqTGZ7FbbIfZyBBy4MUzQ32CVZYuqQBR5mrwyzf90nMY+Lhd
	FKB2W0tSy2G0DAn0T+bMMZwDxyyyz3lMWydVvD5Q5lOU6Pl7nY6zyKhJKfGrvn0tZu8/nXxzKDs
	f3e/vghW8rruboovjCf06FLKgGyBt6kM5b/YMafkHG0GSW5OwPDbBm0L21bZMvPePtNfw+Rkyl0
	8Yg3DwOPgzgSLQjTBQggRed5+zAL/OTX2pat2536BTKQ==
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199891cf.76.1796205658267;
        Wed, 02 Dec 2026 02:00:58 -0800 (PST)
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199231cf.76.1796205657636;
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:39 +0800
Subject: [PATCH v8 07/23] media: qcom: camss: Add PM clock definitions for
 SM8750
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-7-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1035;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=oA5Bz2G+ir7WnE5jUFAf06YCARFuUjSFArGC8yoDOeo=;
 b=P7JZbPpnoNmUv/pjAvfccpkop1EQYONzwMrRke8svz73JdcG6oGZjodsVRzVlHX/qA+LumCMt
 cG2m3ZKxaOIB6ZHpJupzxJ10qh3ZUhru/3HxSDsoXJPPTX/5lSosaCB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: tYKUoKJ_OlnwWQXJV6PlNiR1QJevZ_kL
X-Proofpoint-ORIG-GUID: tYKUoKJ_OlnwWQXJV6PlNiR1QJevZ_kL
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec5a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nHBY7SwiCRnozFZ71QIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXy2W9UfRJatUx
 9YvmmjJdJ0ACDrCKKiYS9F6qI88S2LtZ080MvmIRT4+KgTRIeoSIpAeUJAsZHzUbCTENcffPjkH
 Eh0mILmSEBSRknd1503pa63A/ZF8kyMwb3ICbSGS5KWhUyfyc5hIohqE1LGsDNItzMmw9dGWMVe
 lmdI/7CmAn+gb8cvzEn8q/hgZfxKQlOeQgoRZr7ReJLRpwPo2muYGktFo0j9wjbBl8guLK4rwn8
 PUDLb5iHw87wPE9PjTa/uxYEOOlEf7yFxd+DWszsaI6B4/yga4o3JRrQrhAdWr+MvWxsrv7rdp8
 wsvME2v8edh10gFKQBmq7K/IqReDfYALPkWCmklkngE8l8TgcSfrZKgFzdRF0BpGMIs3sEoGFks
 dzWbtBqON38UGQ7cydcGzavf5QvjNHHyZisiwi6zkj/kPD4GQ+qOZnB4nk55EFEnsIU0M4wVjqQ
 JXXL5uPS/7J/rffb07g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwQrCjvuw/ucc
 C9O/BEfNB7cQbygdkKrTGmTCD7tCLmmFaYr8FUzdpeE3lFHsa/nZEueYWr7kzDWx4O1yrQHVKAD
 Cv78LZEumTzK0i34svsraohRyZAbl58=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add cpas_fast_ahb, cpas_ahb and gcc_axi_hf to the PM clock list for
SM8750. The CAMSS core enables them through the shared PM clock helper
when the device is probed.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index b0a1ff5ec1f913a5af447855633e5dd46a39de9c..18a20a80e4261ed94ef0ca452e657dfbf50d3f5d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6420,6 +6420,7 @@ static const struct camss_resources sm8650_resources = {
 static const struct camss_resources sm8750_resources = {
 	.version = CAMSS_8750,
 	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
 	.icc_res = icc_res_sm8750,
 	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
 	.csiphy_num = 6,

-- 
2.34.1

