Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597378;
	b=ppTPSiDV7siLzA9hjL7vHAE95iUQpvvTtsyJRSrZk+bboWm7xiSE3AqtZgXSD7yzt2jQ
	 sxe15P7Xg96G7xfe6FSeXMeQYQK+FsXEpWAXyMGVz5pm43FKYLJORKJrnp8dWCboUHuRK
	 N5UKYOr7CL2e153hAOaxRXQMWOJZq/XiQztiYbM57vLrQ4NevreeXzjnrnsghQdB11ejp
	 hZTRS1PXwKFrCOHG7ik25H43U3Bu8jq7bIxXvzhVJzliP5HeqOJkaOsEm0dQqUdw6Q/13
	 sifJEsCLAld0my5Lxt+sidIGMKgqOW6MRq2wB9p5qU4xOPbdc68/y6Ok6cTcR054rTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597378;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
	b=1lonfqiQMr2k0M9nciYO6jeVHhsa0MPQHJnYQTxqURkwnXWo+dOVqPdUtNgSLgW94Wo1
	 C//0BHEkHh3O9cJY9BSIOft9JvTlMBg33KijLioJpZjAlR7UsQiRyfr6k+Jyu0A7jWovR
	 zfoudkYMm4ufNZVoLeYqJs3Fkm+rxWCuBuRA6wtirBiGFufbKkgZ4t7+2mkSDo8FUq4F8
	 uSou+6vOj3sw7cqyALjbeBzJ7ckxA8K2aJO3L0sAY8IPzzx4Q/W8XwNpi765jrNiex143
	 ZzBuCkqo0XGYZkcQeOlodp5GyWwTCb3zmdSLWPEMBAyguE2BcGaKWbsTTz4YCtR9lyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+uPF1tR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4EB606A33F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4EB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+uPF1tR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfr3R2075045
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=XgLd9kspTgp+B6xO
	fFz92Nde02KXfw7FQ2UcnyYwqnxOna+bpPzH/FQbj1A7RtMmFKPhWkixO6J7PeFW
	Es2X0TQS+2bqCPGaLqQhjv4Cmg8rJt8LqHGEzznPfCOEK5+/Xbiiz4pe4ymIxfZf
	EYmdKIqpb7WtJiZrAaibBii1rPLpzfW9X+pLSN3kyG5fenZBGJHtjjFejPolZ2Po
	xfPQQjadnrQlSoEHeYfbHDAL59fIpzD/E93u88DOiaExfkUqZaW3wwYhTcs4mY3c
	53iQt/9tpEEkDF1bNw7EciITmhkrf2tdKciv1736SAvK8Y8T7b/2HtmvlxGts/Ev
	5bOakA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5abts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1724310a91.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597377; x=1798202177; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=T+uPF1tRmXLKgwo+DcOGKZzH5xImaK/2a1O8m0Pz+DNzoILwszGUopQ6ZfBf+8A51t
         Cuc+WMvRX4uEvCFhYzloynGVD5IyB6J72xIXeUxLl7Bce8SkwcCM+Gu/Q61VNfcIfFZp
         PCcadLOCMXnO1dVkkYXtiDFLouRuSsTBBd32Sv4j/4X2rP02Tw58sMCY15H3PhI6JAFD
         QQVo/4YsXDltJKg+o1eDP8vCiBMpNJ553dhu8i5oaohFMjEBCtUiPsxT2AWp1y1lHSEN
         dLWb+LCVIR+Sid9ZUZGAMn5voF1J6zoK9XGQl5wFIwNESt1mqHOvhpPfqjnSAQBTuNtO
         Z98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597377; x=1798202177;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=Rz97kbPWi58G8VF8lF9DxiAN4HLoJh3OvP/qGPs6TcmCOn3UMCEq4aK0jzHnZjaYzh
         ik3MD7vDmWkfnG4KBF1EQTOQa2TR95dbi1QHz28B192zs3pMkuIhA0x3JnMAUUMQ54HA
         i76Z4eVrcGVx3lwzhwksBm6ZxlfBgLdRbfa5wqwytVn0cdhXRfQxRb8jS+Yqf9S0CupR
         +Kl9nHzakqNXE0EeFPeWsG1zeR2PMHykGLTgsZ967Lj8u3jcaQk/MG199AMP3hUBaVsi
         4UHq8S68UixRnpfsQCvntX1pQm+Pmfe7yB8olCXmao4zR5EuDgCRF4hK8IxMkkGl8h1K
         qVxw==
X-Forwarded-Encrypted: i=1; AL+hErGXfZHMYM5lo43cxjzK8AV+ZKU5JJHILpkKil+4u0uNPucHOhVLfnuHLbKckM3LPFiihzppt2qPmqzE@vger.kernel.org
X-Gm-Message-State: AB4q+uF3sAIym15O9sGUAk3QdZsVguxXx2waNoU+TLfnkDwETf/YJfdP
	1E4q+xuDgTepNjU7sUaWW7myec/20VEz0zt1Xv4u7e7UyO2CtuACsafi+wZEyuJ+cph0W8l3FH9
	z9rtHMjyZ+bLtUu6fXQIlamiGlA7TYDECA5WubwE2wKBkOVap1JefYs9165NL8KYa
X-Gm-Gg: AZFdTZcFJTQsB6B3jVSS+RQDu2pAtb22BWGAQ4cToRGfg5yKdXbwJkfPnog61vGnDk1
	RcaFWyfju84bu+zlfyt387g92/tUsrbiOYe0ikW48+q8OQELLGO/LXqp2NbFMZSkSEVoStNt/V/
	mr5kpZuowrepW5Y9uwKPnYNGkRN1nE4C7wys0rHE2M7J2fJZaN5c/Sj9P7CQ6IOqkZaspiyVVfA
	Br/aL7BEnZDS0oI1Dj97Do1eZ0LZHdB83ObYdxk1cVRXNRqsRr8qAFxJd6JEqulQ0EtEZAPVGC7
	K1pJzuUpPsBlOPAI23qXgWiBPOUFKpVwQ24J/jUpCpGxJo7sl4JovxFWZyTa86mrts9hDE1U/b1
	L9J6HkHS9IymhGwH6DmWrTokfIb2gTyM/lDouXK9MyYZVnlhx5AMQWHGOYHwT62fuTMNVl/65Du
	/l0wn2NmCqZiM=
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525439a91.23.1797597376768;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525384a91.23.1797597376140;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:15 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:38 +0530
Subject: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=vWZ0NdCD4rhYu1UVY7bJSMcJQHwT3IuVq+xs8xoP9oBp1u6NZ8OkUki0j3ubH25BPL/g3SlD6
 x1FUp4cOHhBD/OItgCgyoxLc4eEM7SKb1f9y9uB62jSGpi6BRM6aLxV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX+unmT8HbPP2a
 13hT1domwW83uqHYG08bzkm5vT77xeLkRiUGSAzbVx+jvPEebf3tczO6gFtq8NPtOw7k9KvvMZW
 fcTGWGHahqjG9BU+xpnzmbxP/ctLqEIMYRGQ7k0e1QHjorkuZieI2EJzpezm3AtNkyQ6SWs7QPH
 tJN0oByok2NCYdQtzUo+dyqWsAa80Wsed2WNeib08jnaHZ3XbYGlGgI3GUHrz0fWJehdQ/Xx4ul
 Kirk2IZhOyuo+kyMjg08pRNHehH1mj/WUscQ7ycIjstc2CKtK+Fejwvd4yUCm0btHUiX7h5/SaY
 9t0xRkdMpwDRErYO2SY1YQTWymsOXkQMO7O4L13uCVWmBdOjKYMAvC53chLczvOekfylr3JQLmv
 VsOhmnTwZOWCMKx66ZmOJN6aThFoFIVXoShkhapSpM/x5K9AHFkl6fQ4qEUkei3IwmwU7x3IeXZ
 znO8mudhZ4GxK3wplJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX+l427nlssNg8
 T2SRwqDeoaLEBRQL3IxPXmQO4SDTu1jjijjICjo4n3zLgfAjlFq4qMqTrWSaLOJ4i7JAfjIYEvG
 ORytdM62Txa9vt6LZUwMEg+A2RczOvQ=
X-Proofpoint-ORIG-GUID: ttgjXnH9glaPEfI599TqtkHzsqPiQHnG
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2528c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: ttgjXnH9glaPEfI599TqtkHzsqPiQHnG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

