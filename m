Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599389;
	b=0m9pXaLymhrSlBstilEVom9nh16DG3Cte3Fpox4JxznHBiDWo4XC7+HB1P/InsdoShzS
	 QvoJ3lYKPqJSTy+hHgaUiGTJnY97gSU2q88EhLdAKOzZY4DadV55hmegIfQH5HXiwnIkX
	 GdSQriVNLE6BHvQ7+j1Dcc0f38E2gM+y3U99rWLAfsj/ANYMb13NqO77nUl1WnGxn867c
	 iLVrYFeibSEcNawrYCZV9Ea5Lw1Y0T6wqfaOoANMB7kaZPk2smIuEDIzjSXvDP0W7vYKS
	 EHQaSS6KtIOnyDkgLfRNmCFrTJCajR4SbU7Y3keH9Pk8Er6jWmMBfDDvVJN4x9kNDtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
	b=gXueS6F3CGinQLePtSLaTJTXDD1x5eOmZNRE09Rey8wfv6XeIplaEkZuhFf+ev1283tH
	 SutWtKjIA7zvP5SLF1Q/Q5yHbkuVkDSFJqZuso8sUixDV51BE/9Ca9Nt3X4QJtKUQLG5r
	 BNR1GuUdKFMTQel6iHWpQEHCqgq6hXlBlBPjxkNJn5Rq7cU6p6G24upDs3BRE6rIuv26T
	 FA+NdPxoyLUJMucHGv8dom42guf3IJOgWRruGsEAu7ycS0VRe9bH7KsMrzefmywb6s5Gs
	 MPnHAGBYYsRujS1YiJIk36s6TsKFyIJkt3m4MlJVIROCWK358mumC+9kDMrVHdj0q4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTxOuAzm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ijrmsm3e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC941606A692
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC941606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTxOuAzm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ijrmsm3e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6H32620393
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=nTxOuAzmBhwP3msm
	z9ebQIPTpdZbJE0M3vzREKazflgLl3SVXqBZnshsyw2ewigIpk6qgSEH7RV7iqrt
	r1Pv91ndHZa+jVynJ591uxoAXGxllw1qzt+L/mKFXZLv0SkFQTI79bIg3bEm4phE
	Te5w25qJEf/LdWK4J8k/0QTFeHXVu0FE2aXICkpfiHJkRMlBSUD2v+mOGqk5ikSU
	A+X89nrbDjB6LrmUw65w7y7vEuYtHjfVDsjYdhDOFCINORRCS1aboYx6+KtUGIa9
	Kd66izjnqkyn88mUezyWHseSSSdzTMJVXrJtpKDYSfCqzl15PfQqndvpHqwRZtyx
	a1SyJQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abtry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso2469187a91.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599387; x=1798204187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=Ijrmsm3e7C6JczHq9FBv0kJT9BTeDLkLzVTJWqKXmqnpa56tbtq/oo5LQOHMeve6Lz
         UYjjgcCRXXH8skcowG4pCStmL6OxcUmbnolCDhZcdUSI0UbiQxez82x/IlzT8j3YGeQ4
         7w4UzT0zcZxCOZl1zAslL+0hMUO9V3PiyCqY26IBFEGW7GEPegy2qrtxtSoL9RwefJCw
         wWlqMdUUzOnDm1AeTDwcvcXU75mCcgdzasrc9f9gQzg9M8JbfKd1Aq0v7Ivpt2BW5eQc
         cGAaPCQDFFIugt5Eda5FCa1ODdBFsrqMtgobwKo8ezHQnpoG7vBv5117Yt6amUwKbD81
         SOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599387; x=1798204187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=25AMi4AshswhY8TfQgLVhZSjbY6oc6mcji4mGx0ED+292whO2oJjRPLHNuzzHlxEHJ
         8byS796qeINhnpCCsBWYfU+IIv77nD6rgzFCJUb9RzwrJU6CNKsSQSY1uZCgg4pS2O34
         bGHW15L9YvTM4uEMd6gZcLk6yXyu75dnOcTayHIKJ3gs9/DRTOCEaPs5NdfhpN40Q5Bm
         3cXSocA+YiBSAhl3W/LjyPNpuuqHIt0oMCLgxMXqkT++0vTT4YJh5xBwuRa16d6irRjk
         TMU6VQ5BtSYdIxijIIlfr8KHfFQcjcdyniJqc3b46h+/6jNAIWlK4avYxPPsQBjzBGCO
         8ztQ==
X-Forwarded-Encrypted: i=1; AL+hErEk18+ralRsJGfbKFf7932g7FYjtOPGQhLd31GhBxbL+dTys1TadqLWz4Nz//SLxC67gXGjqMPz7Tdr@vger.kernel.org
X-Gm-Message-State: AB4q+uG6UR0LqFmPvb/eGp214Ungq36acALZbBVG43m6AJ1v6sXH6EAU
	AUkPkHVt5VwsV3oBsnE089oKb2ehrg5QY0m1Fjmau4ZYayHOLQyZ7IyToMi3oS6VP124+CMUUjd
	j83mocsJANZQII2j0DH0FVGxBvg6L3mxVbLM+DeatwDbOo79M2rPQPv3w+BdWmKTy
X-Gm-Gg: AZFdTZdASzRYITz86hP2CWKSTYMxy8v4tZ8oOQFs3FT/gmfLeuOpNNUj8/dt283ILII
	tDq4jkUEM+Jf6hDZe9YGN5XDOlmMO8vcLiOVeNVMvLO1SkbM9rzcykzYqTIKis0wAYX6WrWaJIg
	t5OauPfCfhx+l/qkINphNI6/kzml5vBw+46Jd7wdfeOUH5v0sQ9wyjwUopXKIh/xTCmmSQv7Lw0
	+FZdHTQ6m8Qd5HcmSlrU11TupPIHsnvt82UWi/DPC/fULCXi5HTKxkLiMMriacxDIG81MpYa43z
	nAr/y21zMKRDKfvX9B+GxHj2ASFnJk2V3iKRNH1TaBU2sCGs+my8hVCCV4G9bXETmkJQttOaxHz
	wYmMNo8PZejxzDvNQXkwpFBPsTfp21YKnadfg6hnAMhJuNk2Yx0PafTCruHpipqBjpAY/+d7oce
	KGT50WYSNyEzE=
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id 98e67ed59e1d1-3b9702e051bmr4137981a91.64.1797599386600;
        Fri, 18 Dec 2026 05:09:46 -0800 (PST)
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id 98e67ed59e1d1-3b9702e051bmr4137946a91.64.1797599386063;
        Fri, 18 Dec 2026 05:09:46 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:45 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:38 +0530
Subject: [PATCH v7 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261218-nord-drv-dt-v7-7-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=CrdCTINmJ7GhVO7PvJdC7OZeJSFAW/r2eJz3zFQh6jOREDarg2KPdIKJhPMfd3ZgKktm+RAmh
 QQK7oYWwNupDwW79SU7PS5l5rOzdWoLUV+dh9Wb6RSqhF8MAQyxTUou
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25309b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6ra1G1qaMNGf
 FYs4Hy/atlYSvTJLZs88MbgdVgH2m4JBEqfz6x0LTBqpcgdFhHvKCYv9w52/7l76aUN4GA1khnb
 0Zatx4ezbACWEDk7Vq9STFxaaP0OGS4=
X-Proofpoint-GUID: 64WEWuSQv5jMZxmrkqIGiiHcCAzaxYig
X-Proofpoint-ORIG-GUID: 64WEWuSQv5jMZxmrkqIGiiHcCAzaxYig
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX1yinPw4wE8RP
 qwNtVpaEeVbjjmzkLZYqXYeGqwn9FqDXFJvBWpyX68QVKDT4pQfctJY6dvNHm+QYU83yVV/kf0T
 ipkzNZxC/GOXIdf4yFK4DBehE9BoRTZ2x1gfCBVfcLc7KkUzo4aqnakkDexj3okfau3KJHFpNPU
 OwPf4rtovsiLxOPOWTLhakSe8vBSg6+jnxddEIGYZid/rHmfMQayRAWXpEcZZZhK/TDd3WfCqiX
 hSFJZodrGa/2wONu9WVAx2oF43uAqyXBwkO5HcIZCDlwVOHJwyV5k4O1zlJCz4xtAQkhgXuMCxa
 4ydpy/SVT10c6ZD4VWnHy4I4/8s16JWlzcSClT5ycl2WHwR24Iv+fVT2Bc1sytdVcneuieZQuwy
 Mvtv7eeBlcrhd/5HUddUHs6Wsr5mOvlCZj455EaT2k6wAb6t37Tk+Wv8rusXtXyczjqIBpDjmOt
 BZ03JHHh9ltQgaPq8wQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 8097e8f9144e..9d8a274f7556 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -547,6 +547,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

