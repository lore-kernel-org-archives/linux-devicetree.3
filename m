Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619651;
	b=iLsl+xeS78w5ikOxxuT0SKE6oRASIwlGwykQQVfm0VGphDoqBX4+sQauqOH/JW98/MPQ
	 oTSV6z1aMqCdj+pSsyZnIXC8XEdOOwCpNSA2OZIH7fLa0EhGJxxEnX3PMCQ40vwpP4uMO
	 d2zrHlq+2chS2fyE1HfaGwt/1VkxFYqpoaHk7oAjE3KAOOlD0G9EvTfKq4P2mrD0yUmR1
	 yr2xzsE4iyKalauzghlJLjkHRkZshKE1Ce5p54D5bAKpY4gDrZHtvy+YwkTWtUFakU+cH
	 GNwr7BfA//XG2HaGwCpYlCHk3aElD9ZtnRda1aYOTh56VNyp7wyBKv6oFPjglcmL4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
	b=v3ew1sGaBibm1g6mwfLumMybaQKrrVbFLC4eGW/tOJHIfzxXSpiGDjT9oJLmrOcKYZ4o
	 XXCxGrBm8hvYYl8cFe+HNdnHeQy6nWdzFtKI6h19qT3PeaLFpOw/F3gpMM3mzM8mJeyme
	 acby+EhFkouYXdexRcd+QkAK176pguhiFx5mQxlawe9YiSFS4qSLQh0eD3WnIlQJ4nIlu
	 c3VLPub7H2uE53itjhky2zpfeZo7dPXe75ixrtNSiJV/eAFT6jDEc90y86aEWcyVq78/3
	 SI1Qlsiaw9mOH/wTKso/XpwuGmt/Q67WSUGzcf37OUlal7oZ3iNmn0eVqTtmSrZDjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKKZhKm2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDBbOQv7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D27606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKKZhKm2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDBbOQv7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746NUe3400434
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 05:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=; b=AKKZhKm2yB24GLjH
	TL1pIC3UUdIZdkl+YQ+RUzcXXX8l/ZJXGjO4iZNZC9F6wG+hcoCHQa8c4aIey9hf
	V8xCWw3Ho4WX8ukoxW3abGVIzOYSwugpWrLeXt0FlBSdK+JHngt1KN7cHyaVCuhH
	/B25ZajBNUJ/MFwm/TuXKBxXPXThclm7ZP4MtS8NMppIeEM8Vugct4hox7Wr75ox
	CTk+JP3zkv4Him5m7dzBlrxH4sJ6vvD4FMqHFBfrE0OlIuL+sPqJTx4wvm0XW4hy
	oKy6Yob7RCFj0qlauVuJ3zFsR5gsMyh0rGy5CuqmtYKykyGqQIySVYILROgsrrMS
	LombFg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh5mer-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df69e39c53so2077366b3a.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619649; x=1797224449; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
        b=fDBbOQv7FHc3nhTGpw8zStOth2bheNK7+s42XmOkhTFM5ERTFjnFmGgj7TA1ZVJzpl
         YXH7HFjx+YwKhq/x+G1ex+BAwJMOJTzU1piLFQ7M4ATPtKZsSOGJfqntABcFxBj83KOx
         SmZKu30UtCS3oRfPrctaVbsxCdaxyGe4caFxmiF6yRNU0OGaHcc6uARZiwjNTNzvaugX
         xG+9tEKUgUTrJK1dDcwgbpJgYNoSacrGzi56bGlqEVk4DyMxtCLrMiNwW8kjGxzCE/jm
         0Nh03Dvylk3IdH4givLTzP0F0R84RIPaJISrLGsA9LagPTcfeblfKcnD85uEhx47Sy9z
         IfVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619649; x=1797224449;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
        b=TQ9RWOiXWvVm/Du9BzDvHTduz7XYbnkJ/cFKy3rVow26SfwKO4q5fwSr0Hn8N+/MXA
         O1m+4gQdUxpVRfTsJPDoGdMMHqYDaPY6zYC1iUSaJAqMoWQKLsbJaHwV0HpucH13yPOO
         gzOODFteFYfKdfOlVfPDiMU2VaFZ8hIhBtM33OrtiAZP/rBLrOH7ZGyWcXru+gjRSx3C
         Ds7k3s1Mq/l3un1Dp0zEmnU1utsHgay1Mpt8cOn7sO4HDd7riVZzZZsg+jj5VyH3zGNh
         1k7jqrGTTdL9OYJuSnxAo6Wd12c0KpgUa+ALi2Q1lg29z2Hq26NSpCHk21+u+NQquG2O
         YISg==
X-Forwarded-Encrypted: i=1; AL+hErGPXboMzKqE8KHfo4t8FCl4vnpnhVMmjVxt/2JvwTBimvjA+VL5UQgITsAesyF7Pq1PxFqL6WBMBhBS@vger.kernel.org
X-Gm-Message-State: AB4q+uFpbKlv9lQCrS7Qge5hnF8r5kleb3lBqk+SDSr7jq921BZjrLpG
	eIEs2mjKMDe4mUpjxunl1tf1Uriz6bAUSGSbbpM/SkoPy8TbjAAbBo1FTqEklk8Qwo0AkUIsbQb
	BbPwJzmFgaqawC6F/8hdgccgCC/LpKFkVYgvZF4HjnwoRcD9GOJ7E+7T0hX/omhf7
X-Gm-Gg: AZFdTZfUsffAjUL9VtffT5mEt6zD7HTmNlk/96MyrfP/U0Zufo1glUfgZenVwr207t5
	KUWcOjDajQvz8vMOtwwKrMC21+cPYu4ZokimM2BcYpE47cZqLTd/0X0qIWaDvb8fMagQ30EXlur
	JqpQO2weEGw+3IUaUvZ5wF1Xka9/SnQlX0YHQtyjSaJI5gbAPX6DVN1GDo0bqBcpgnDQmqpKqDx
	LVH+QgmNYlOScbhgaw66y+xPN3X41TJfJ0tZvLZvzeQ3W+magpChKfmbDgUo60PhEySWagrriGt
	YeAMzGccF8fcGAqB8eW0GpxKUW0J9rzQXf0pDIp/25Zc4ii80Y4cEE6q0mvSnLhO1ypm+b32TyQ
	xsmCZa161vsksPR+m49Zy4ggx6S94qbGXnNmH7Exihebp8lRP+yN8h1WQ4lXJlLsGNtLA/nHbBp
	1fn9ih7clMQhEt/hAZse40uOU/ag5+
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr8218284a91.0.1796619648803;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr8218230a91.0.1796619648309;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm6563317a91.4.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:21 +0100
Subject: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zYRubnAELMYozriy8q4RaJAMtYOu9v/VXSi2ZIOht3g=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1sNQGm8UCa42CcgGGfdEGzpEHYrLGxV0CHl
 /Cn7k/gXDyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bAAKCRDBN2bmhouD
 1y1lD/0cOBiBFls1tYQRWHKqcAOjmm0y+YvDVTHWahxjVrm/Aroaj5V5PZsV9Sw0QjQMpAvPEXW
 AGyZ3DLbFdVW8MGQ9/ManHCsV+6ecvG+T0CfElzID0v37jhTxIS983vFqf9ITyJF/6l9ozgfpt4
 Z0js8I5XaJ8S3B3OZ6+fWC2VY4bpfqES+WyG44yK07TOf5pl+eOiAcAt3FaYp+qhWnW5jjbTkhe
 wO1sdkLxAdHMueKmQbMNDJxK+Iz/3xeStJ7yYhh5NWriacnVJcp4Uee0s7O7AuWIentJMNP1kKM
 uuBIb5ZY8or33aF+OeZAgaQKBlb0u16C2gOnMw3WJAtfc81SnJZROXFpofUNsNqQI7sWGpbg6bp
 UkYaH4U9uieKq4iW1en5ep0r6ZkO9csQEmYwThTPYop6S/cT0S07YRI3a2ZXWBrKZ8vxlt2WJHp
 EOLNofFRh6HE7xwZqY/htLMuUNs9ajJ6lrXWYzaQYPzOcqEXAJomK93dzkSAD/PwXHjdVxEcTxQ
 jXPU/OWgbWfdWrFcQStqtIP4Tm8V32osvnS4jrclRy0ACw8X8wOXxBiVcyk0IqybO7gFPK4JS7F
 PS78tacvlABYLCf7edbcZZJw/JrmvgGxITsgR7ZczW6iym8LMTDaQlK0vl4lFhJ7WxGrfAI8QjK
 HJFH08FvJUm5kAQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXw+WKsbG3ZEkw
 GbDyhfTsjlh/4TGsmpfIrTntAMuNxlOuZyDtoxjSOSCWuCqmcyt30IAKOQZMt0wEnX/oZfaL42X
 U1mCwYpM8W8iFfdMDmOHzuqG7EZj4hfVp63BGg43+vD6CHYaYhcCkkPMKphamkcvv1H27mTsFOy
 g1y3eH6ycxYT85BPXipSY8D4oXn8sVhtpg9bEtXiunpONApLN3/YVvwKlzIBhd5HjSztT80ctsB
 3b9QVMXQkn/Okauc53NI6gxz6tToNoFMI+FOqLtVcjZgpzYBGpFy7ygA0qK/H2M1W/8GC/b8Cuv
 POTn25R1gPsi2pF9siAn5+/2VJzKo+biXX2Q2MT/nXiSKAFbdEL0NksVQXQenpAE7qBPCitMbin
 37gaxjYblJdo0IqE2MuAssl831vEM38Y89POkI8AHfmM5vP/2c4jxs7oOuEU1RD3FloOnyXvFz6
 pZdFhlmtKJ1SAfLcXUw==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: Svd-YqECIZqNZcmBsPoEJIghyiEezKhK
X-Proofpoint-GUID: Svd-YqECIZqNZcmBsPoEJIghyiEezKhK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX0V+WA6Ikh2Fq
 DOlejNVP0Q4tkdWMS1tzjMCJkh2bB334BjYm2s0x1V5mu8F6zVPTeo1t8HslxuTfYrWpxxLl+04
 N5SOzuEiAyEhPafm5+EBI2c5tv/iTpY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Allow scaling the domain rails with PM OPP, which uses the pixclock
("extp").  This allows proper votes depending on requested HDMI pixel
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..ca3966b17a53 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	if (hdmi->extp_clk) {
+		ret = devm_pm_opp_set_clkname(dev, "extp");
+		if (ret)
+			goto err_put_bridge;
+	}
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV) {
+		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 760d4721b201..655ca0598eea 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
 		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
@@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
-	if (hdmi->extp_clk)
+	if (hdmi->extp_clk) {
 		clk_disable_unprepare(hdmi->extp_clk);
+		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+	}
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1

-- 
2.53.0

