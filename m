Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635264;
	b=bl8EUbQ7FnrCt3tyqSxFaTE7zrGCAg+WR56vxD0H5azbYTfz7IeIRUK5nZjOABq8JMCP
	 VQmA3w+dY6RYBDx6oqjt34bLhfBAP+pCMEaXkZ9IpVdtAX6BXRxc6pzraADOzr1yCHQTJ
	 BmIRTZRF9V/UapOFuno95rJNfkYVdH7mjALxF7yrB2zxj599TR291aSDjATIcT5zIZE3t
	 IyoDgJpjlnSXvfcGNvSHbkMuMlCNhUUgdjnszwu4NkxwGdUNC2uq9pIy5fr4fn8J4iRNR
	 Ayo9Zhod8gCugUkb4xPT0tf2LJcRLuabYjs0IxKMOkBjTU3w8SmjhyuJ04NyQpdO+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=;
	b=pmeOL4GfLwgBBtNr4Kga4khRrm6lVsWFt3g9svA1+Delm4Urd2k3RwFJdDRgE8ZMTeJv
	 owVtpgBTQC/qRxpprWO3wyyEKw3CRq2H54u8G+lzxn5ghMSgwRayIUDVceAecnfodXEcc
	 Ljew+102x6onzDG8P0QW0tLFaPMPhPbLRTh6H6EEhbrQDnAVoz4MRLSLugwjp+J0l8XgD
	 fx5kQ1daDOpa2ZVCJzADKb3rXH/vnl16fNQR+JtBGG/5JQHwkCFmecvFk9bvdyYLmEEpI
	 ICygVNeP6DpJgrjrN1MbIIxOlStrW6H/cKEsGZRBefJU0VPmOs7BfJsa9xBUrRIubFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWcUFJwH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMZE3MCc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E1F60A3813
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E1F60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWcUFJwH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMZE3MCc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXQ5331589
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=; b=eWcUFJwH3W3IQ5Bd
	+2cVIFa35AYwTDn5ztBxANncUGazPwJ8+hYqfaZwwEgLqOHRQvZzkgu5JtVXsHMj
	qBT2A7nQF0NYyuWMSMwX78U/TBsGhCV4WikF3y7c4zmR/dBwVqCfruMsrKTm1F0z
	QRUTm51vPo2rozX3VtMtYS/HlwFVt5n1a6kSJph9iYbvz9FC1+qDmMLP+n2c3YoW
	g/o0D/F+gx66NfMh6+w0H5xQuuniPvlhYwl5+V2iXv/5KghCSujOIopnqe3fDl/n
	kkvR+EeZViRla4/XrKlFgklhXTptVvDQJjLPpr9MPLJpVUqzOPAdd3HgsucF1w3K
	3oWUHw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so255120085a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635258; x=1798240058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=;
        b=YMZE3MCcPdJxI0CFR0amW2SFDNNPw8h3ITL2dne3rymdsrtcl7PEFHk86s62JWhvuF
         SZEOgND2rjUyL6eQCbm/MK62/W9kELRbRin5eFw7XubgjaKVjMTuR5YBQbq24Slp89Bn
         8Fqj/KwFdQJalx6kjis1U+omXGchf/2gZ5DB/hoX3F8PE7E6ZOXHclrh/WcGiHiQo4l+
         drwPPd2oz8AuynyJbW7Mt2vDw8xC/uYDYtFBQ5Rzd8uSBz0/nJM+OeQhsSuYLQXlYfo8
         119OHhfcKldY5ZEWgXFlU4r2WB5Xg9MWXp/ei5QzymuL3PCovWNVdEgK6H/8TG2m9EYp
         oCFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635258; x=1798240058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=;
        b=YXtwlGJh72KtnD+uUFWqR38gR1LYNHNgP2CccDicPCXRZnGI6pGqBeaLNDLa98oq/b
         561YVlBkphwshEdX5SB2OkZKoC0ZABLeE3q0QEA1MVv3AR2PSoxvQqLp6NIAGNlPU1e3
         DV7YZ+nUM81zhim0tPN86shH7/xxpO+7tGcyCiHSfNoWFVoFk64/vVv7JHIIr81jDtx2
         KV0ypuLUQ6OV//QBbyzf+xmU/GQSKOpAVSdQUMQJOnQqnPNXCuCPuv9N9VNIX1MPMs3Z
         4iBRRDxuPg+vCa4O/FXoFi7zupDn71qSrTBT2izhbGRIguYAnQnQICGRs3T8kdAbVVh1
         /wpA==
X-Forwarded-Encrypted: i=1; AL+hErGbUo7EGdlfpm0h/JKMdlxEGi7U11XmBiGJ7fyXi7WyilqH5ymyxgyks73EIkrolpYU3NyZiQrZJRxj@vger.kernel.org
X-Gm-Message-State: AB4q+uHC3UHRs4XbspbK7mRa5T6ETnmPLkxyxVN0EwLDvRsIDq5ujV3W
	/UpzUURu0LgheUA1ar7xRqcmOQ1k1h2rM0vQ3oQlt92A9wWY+kVkPRuWr833D4BcXuJwpj2AUVO
	NKq4JYlnaJFvJBq/9z+my96bzm+FewwprO1iPILFxknJV5TkAyTnAuErGOl8Ne0VY
X-Gm-Gg: AZFdTZf5y6ogoErZS3T0vHB9wt9ZixQ9rlLosZvQ4P8jjNQ5zuGrAO7YZ05IoagEec1
	pR/fnERBVeMH30jvhwQPdCmJM5dB+yfdn33jxqOyhQ5cmJBRfiOlApmQEhANqyKBF5JfL+w4ocd
	LTxw/Lk4csq8QefR+L0tzS9gvDuvQihE94hHh5xp5Nmq89KjxJc6XHm3OYniuxAwmUEufg6wMhG
	WsEQXvoRnOseKviQEoa1XTehKuG93opfzKO3ksfosENPqIL2AA0ZW5418/CAZ4OcJIwkKDoOZir
	/jHmbRwWnjm7wZHmqB3jUIJpUeGsXN5bY10TxX/APwsdJBzjI6N5dXUlzm79ZTrgn3FdB+KYDMs
	3jllNln94VJh0CKMlP0j04adQ3hulEnSzP3oo7mxf/4Q9W4nOokEeVZWc9okVXbPM/mkwrENBvT
	Ikyr2qsezcZPh0DdH/u88UNlXL8kta04dbuMLW48/TlCt/nAUNEvWaDamjHFQ1wGObURPvAp1P
X-Received: by 2002:a05:620a:6301:10b0:94f:1ae8:1a26 with SMTP id af79cd13be357-951de1824fbmr6869885a.77.1797635257707;
        Fri, 18 Dec 2026 15:07:37 -0800 (PST)
X-Received: by 2002:a05:620a:6301:10b0:94f:1ae8:1a26 with SMTP id af79cd13be357-951de1824fbmr6865785a.77.1797635257205;
        Fri, 18 Dec 2026 15:07:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:20 +0200
Subject: [PATCH v16 36/70] pmdomain: qcom: cpr3-gfx: compensate for silicon
 aging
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
Message-Id: <20261219-cpr3-gfx-v16-36-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13418;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5ZB0ndCl4ZeM74nt75lI/oSTe5UVQjUFrwnSIJ8Hxro=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwx3yOpOcfYtNdMxPmaJDBKeXpGBSDGLfwrl
 U1xv4QgUOWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MQAKCRCLPIo+Aiko
 1f2+B/4i6dXn+oTiSS2/2FlnV/OUSPz8A5CCovFGXXoqAC+7NmkoITm+dbo6N59nfBVCvvAszXw
 AtR0T7utSNpVfe+vQ/dGOjy4ydNP260vtkZX1zu4YChH9eMPEDfml36q3NoNS/Ig200MRS1MGpj
 dTc0VA0MtOeXb4E04KMV7DvD6/9kSY8yHFuP2AKwEermOCLjcgXahUSB/Nr9BF+CrlkONqLXmRE
 6TyMwOnSEt9wy4Gh4BpuCnwBEEYyz5bAlG1Dat4tkgr+4ovIC7VAqC7LzVZcfJ76G7xgR5AZ1ab
 yjrCr00FSQ3t7YvdXq7tN5SGV8Rbpd9OIHdULFfCPZ+DNPok
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: ITo7jd2EdxjD62oSB1q3eJvM6hduaw4X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX89HOEY/SCpf4
 Zj4wNEdwhJ8mA3gB+jFNYEplaRqdD1/bPPyBdrQWKgXk5kMrErCaQfYrkboUuTl7to1RqsikTnp
 CjWkr5sN7cxLEB5cINkfxUcvck+wAMI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4xdJME+ptD9Q
 2pMCEHevdVu1WHqtWSSyS4zDf414oZMFQhfogTfxqX9ACHDYWamkQRCbzbj5fO4XMU/om9DBHWe
 2Ci1E1bGyrAt2iJ28W+nSlPiHuuluNF1RxYQWtODcKCNGcA7D7o24FwIA9wACPJuwLBVwT2ih9I
 WDc8Mwq2G2uqDbnEESM0rwxt334DLqbehWTQRFlZrfnDzGZ6GK61oW+P95j2RkB0eRbjLr5770w
 ccntZ4GcZbRlfZUf8bmDuaWC/1zV5nPigSibbYyKVwB7luxTsFpoUZ+UW7D9vJjdKS32QpnS8ad
 vdh2isETccb3zyaar68ylBtv8XP21iYo/NARL5yT6HOHzqeqeUXP9hY7SxAMQmxauNvgGkpDZOF
 1JyDBwf9WGXclCP8eCSD+J7Ts3ZFXDofgwY2p0Z3ck3eDBndnr2SUODeSs11VPAEzV/UZpiEjAg
 yy0vtxEIDYxli5PwUjA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bcbb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ha6uCfnYLKxsnA3mWbsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: ITo7jd2EdxjD62oSB1q3eJvM6hduaw4X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The GFX CPR targets the quotients the part had at the factory. As the
part ages, the closed loop settles closer to the edge than the vendor
driver allows.

Measure the aging sensor once, as the vendor driver does. The first
time the GPU runs a corner up to the 510 MHz one whose ceiling is not
above 905 mV, force the rail to PWM, move it to 905 mV and compare the
sensor reading with the fused initial difference. The resulting margin,
capped at 15 mV, raises the target quotients of every corner. On
MSM8996Pro it also raises the open-loop voltages and the closed-loop
floors. Until the measurement is done, or if it fails, the corners
carry the largest margin. MSM8996 compensates only from fusing revision
3 on. Without the closed loop the sensor cannot be measured, and only
the open-loop part of the full margin applies.

The rail is moved outside a corner switch for the measurement, so the
voltage and mem-acc sequencing is split out of the corner commit. The
margin is applied by rebuilding the corners, so the corner init clears
the table and frees its temporary data, which makes it safe to run
again.

On a db820c (fusing revision 4, fused difference 12) two boots measured
19 and 20, giving margins of 2.4 and 2.7 mV.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 277 +++++++++++++++++++++++++++++++++++----
 1 file changed, 251 insertions(+), 26 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index ea4d04f38318..765b133b6d65 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -68,6 +68,8 @@ struct cpr_thread_desc {
 #define CPR_GFX_LIMITATION_UNSUPPORTED		2
 #define CPR_GFX_LIMITATION_NO_CPR		3
 
+#define CPR_GFX_AGING_TRIES			5
+
 struct cpr_cl_corner_data {
 	u16 quot[CPR3_RO_COUNT];
 };
@@ -92,6 +94,30 @@ struct cpr_cl_desc {
 	const int *floor_range;
 };
 
+/**
+ * struct cpr_gfx_aging_desc - silicon aging compensation parameters
+ * @sensor:      aging sensor parameters
+ * @min_rev:     lowest fusing revision compensating aging
+ * @level:       highest corner level the aging sensor is measured at
+ * @ref_uV:      rail voltage of the aging measurement
+ * @max_uV:      largest aging margin, 0 for no aging compensation
+ * @ro_scale:    aging sensor RO scaling factor in quotient per V
+ * @diff_step:   quotient per step of the fused initial aging difference
+ * @diff_width:  bit-width of the fused initial aging difference
+ * @oloop:       the aging margin also raises the open-loop voltages
+ */
+struct cpr_gfx_aging_desc {
+	struct cpr3_aging_desc sensor;
+	u8 min_rev;
+	u8 level;
+	int ref_uV;
+	int max_uV;
+	int ro_scale;
+	int diff_step;
+	int diff_width;
+	bool oloop;
+};
+
 /**
  * struct cpr_desc - CPR controller description
  * @min_soc_version:      lowest SoC version the parameters apply to, 0 for any
@@ -103,6 +129,7 @@ struct cpr_cl_desc {
  * @oloop_adjust:         per fusing-revision-group open-loop adjustments
  * @rev_group:            fusing revision to @oloop_adjust row
  * @cl:                   closed-loop parameters, NULL for open-loop only
+ * @aging:                silicon aging compensation parameters
  */
 struct cpr_desc {
 	u32			min_soc_version;
@@ -114,6 +141,7 @@ struct cpr_desc {
 	u16			vreg_step_fixed;
 	const struct cpr_thread_desc **threads;
 	const struct cpr_cl_desc *cl;
+	struct cpr_gfx_aging_desc aging;
 };
 
 struct cpr_drv;
@@ -147,6 +175,9 @@ struct cpr_drv {
 	struct clk_bulk_data	clks[3];
 	int			irq;
 	bool			cloop;
+	bool			aging_pending;
+	int			aging_uV;
+	int			aging_init_diff;
 
 	struct cpr_thread	*threads;
 
@@ -219,6 +250,42 @@ static int cpr_post_voltage(struct cpr_thread *thread,
 	return 0;
 }
 
+static int cpr_gfx_set_vdd(struct cpr_thread *thread, int new_uV,
+			   int fuse_level)
+{
+	struct cpr_drv *drv = thread->drv;
+	enum voltage_change_dir dir;
+	int ret;
+
+	if (new_uV == drv->last_uV && fuse_level == drv->fuse_level_set)
+		return 0;
+
+	dir = new_uV < drv->last_uV ? DOWN : UP;
+
+	ret = cpr_pre_voltage(thread, dir, fuse_level);
+	if (ret)
+		return ret;
+
+	ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
+	if (ret) {
+		int now_uV = regulator_get_voltage(drv->vreg);
+
+		dev_err_ratelimited(drv->dev, "failed to set voltage %d: %d\n",
+				    new_uV, ret);
+		if (now_uV > 0)
+			drv->last_uV = now_uV;
+		return ret;
+	}
+
+	ret = cpr_post_voltage(thread, dir, fuse_level);
+	if (ret)
+		return ret;
+
+	drv->last_uV = new_uV;
+
+	return 0;
+}
+
 /**
  * cpr_commit_state() - apply the currently selected corner
  * @thread: CPR thread
@@ -233,7 +300,6 @@ static int cpr_commit_state(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
 	struct cpr_corner *corner = thread->corner;
-	enum voltage_change_dir dir;
 	int fuse_level, new_uV, ret;
 
 	fuse_level = corner->corner.fuse_corner - &thread->fuse_corners[0];
@@ -254,36 +320,91 @@ static int cpr_commit_state(struct cpr_thread *thread)
 	if (drv->cloop)
 		cpr3_loop_enable(&drv->loop, false);
 
-	if (new_uV != drv->last_uV || fuse_level != drv->fuse_level_set) {
-		dir = new_uV < drv->last_uV ? DOWN : UP;
+	ret = cpr_gfx_set_vdd(thread, new_uV, fuse_level);
+	if (ret)
+		return ret;
 
-		ret = cpr_pre_voltage(thread, dir, fuse_level);
-		if (ret)
-			return ret;
+	if (drv->cloop)
+		cpr_cl_start(thread);
 
-		ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
-		if (ret) {
-			int now_uV = regulator_get_voltage(drv->vreg);
+	return 0;
+}
 
-			dev_err_ratelimited(drv->dev,
-					    "failed to set voltage %d: %d\n",
-					    new_uV, ret);
-			if (now_uV > 0)
-				drv->last_uV = now_uV;
-			return ret;
-		}
+static int cpr3_corner_init(struct cpr_thread *thread);
 
-		ret = cpr_post_voltage(thread, dir, fuse_level);
-		if (ret)
-			return ret;
+/*
+ * The aging sensor is measured once, at the aging reference voltage, the
+ * first time the GPU runs a corner up to the aging one whose ceiling is not
+ * above the reference.
+ */
+static bool cpr_gfx_aging_ready(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_gfx_aging_desc *aging = &drv->desc->aging;
+
+	return drv->aging_pending && thread->corner &&
+	       thread->corner - thread->corners < aging->level &&
+	       aging->level <= thread->num_corners &&
+	       thread->corner->corner.uV <= aging->ref_uV;
+}
 
-		drv->last_uV = new_uV;
+static void cpr_gfx_aging(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_gfx_aging_desc *aging = &drv->desc->aging;
+	struct cpr_corner *ref = &thread->corners[aging->level - 1];
+	unsigned int sensor = aging->sensor.sensor, tries, mode;
+	int diff, ret;
+
+	if (readl(drv->loop.base + CPR3_REG_SENSOR_MASK_READ(sensor / 32)) &
+	    BIT(sensor % 32))
+		return;
+
+	ret = regulator_get_mode(drv->vreg);
+	mode = ret;
+	if (ret > 0)
+		ret = regulator_set_mode(drv->vreg, REGULATOR_MODE_NORMAL);
+	if (ret) {
+		dev_warn(drv->dev, "cannot force PWM, keeping the full aging margin: %d\n",
+			 ret);
+		drv->aging_pending = false;
+		return;
 	}
 
-	if (drv->cloop)
-		cpr_cl_start(thread);
+	cpr3_loop_enable(&drv->loop, false);
 
-	return 0;
+	ret = cpr_gfx_set_vdd(thread, aging->ref_uV,
+			      ref->corner.fuse_corner - thread->fuse_corners);
+	if (ret) {
+		regulator_set_mode(drv->vreg, mode);
+		return;
+	}
+
+	for (tries = 0; tries < CPR_GFX_AGING_TRIES; tries++) {
+		ret = cpr3_loop_measure_aging(&drv->loop, &aging->sensor, &diff);
+		if (!ret || ret == -EAGAIN)
+			break;
+	}
+
+	regulator_set_mode(drv->vreg, mode);
+
+	if (ret == -EAGAIN)
+		return;
+
+	drv->aging_pending = false;
+	if (ret) {
+		dev_err(drv->dev, "aging measurement failed: %d\n", ret);
+		return;
+	}
+
+	drv->aging_uV = max_t(s64, div_s64((s64)(diff - drv->aging_init_diff) *
+					   1000000, aging->ro_scale), 0);
+	dev_info(drv->dev, "aging quotient difference %d (fused %d), margin %d uV\n",
+		 diff, drv->aging_init_diff, min(drv->aging_uV, aging->max_uV));
+
+	ret = cpr3_corner_init(thread);
+	if (ret)
+		dev_err(drv->dev, "failed to apply the aging margin: %d\n", ret);
 }
 
 static unsigned int cpr_get_cur_perf_state(struct cpr_thread *thread)
@@ -330,6 +451,9 @@ static int cpr_set_performance_state(struct generic_pm_domain *domain,
 
 	thread->corner = corner;
 
+	if (cpr_gfx_aging_ready(thread))
+		cpr_gfx_aging(thread);
+
 	ret = cpr_commit_state(thread);
 	if (ret) {
 		thread->corner = old;
@@ -448,13 +572,46 @@ static void cpr_cl_corner_init(struct cpr_drv *drv, struct cpr_corner *corner,
 	}
 }
 
+static void cpr_gfx_corner_aging(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_desc *desc = drv->desc;
+	const struct cpr_gfx_aging_desc *aging = &desc->aging;
+	int margin = min(drv->aging_uV, aging->max_uV), oloop = 0;
+	unsigned int c, i;
+
+	if (margin <= 0)
+		return;
+
+	if (aging->oloop)
+		oloop = roundup(margin, (int)drv->vreg_step);
+
+	for (c = 0; c < thread->num_corners; c++) {
+		struct cpr_corner *corner = &thread->corners[c];
+
+		for (i = 0; desc->cl && i < CPR3_RO_COUNT; i++)
+			if (!(corner->ro_mask & BIT(i)))
+				corner->quot[i] +=
+					cpr_quot_adjustment(desc->cl->ro_scale[i],
+							    margin);
+		if (!oloop)
+			continue;
+
+		corner->corner.uV = min(corner->corner.uV + oloop,
+					corner->corner.max_uV);
+		corner->cl_floor_uV = min(corner->cl_floor_uV + oloop,
+					  corner->corner.uV);
+		corner->last_uV = corner->corner.uV;
+	}
+}
+
 static int cpr3_corner_init(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
 	const struct cpr_desc *desc = drv->desc;
 	struct fuse_corner *fuse;
 	struct cpr_corner *corner, *prev_corner, *end;
-	struct corner_data *cdata;
+	struct corner_data *cdata __free(kfree) = NULL;
 	const struct cpr_thread_desc *tdesc = thread->desc;
 	struct dev_pm_opp *opp;
 	unsigned long freq;
@@ -465,11 +622,12 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 	prev_corner = &thread->corners[0];
 	end = &corner[thread->num_corners - 1];
 
-	cdata = devm_kcalloc(drv->dev, thread->num_corners,
-			     sizeof(struct corner_data), GFP_KERNEL);
+	cdata = kcalloc(thread->num_corners, sizeof(*cdata), GFP_KERNEL);
 	if (!cdata)
 		return -ENOMEM;
 
+	memset(thread->corners, 0, thread->num_corners * sizeof(*thread->corners));
+
 	for (level = 1; level <= thread->num_corners; level++) {
 		opp = dev_pm_opp_find_level_exact(&thread->pd.dev, level);
 		if (IS_ERR(opp))
@@ -543,6 +701,8 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 		prev_corner = corner;
 	}
 
+	cpr_gfx_corner_aging(thread);
+
 	return 0;
 }
 
@@ -703,6 +863,20 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
 	.cl = &msm8996_gfx_cl_desc,
+	.aging = {
+		.sensor = {
+			.sensor = 29,
+			.bypass_mask = { GENMASK(23, 0) },
+			.gcnt_scale = 1500,
+		},
+		.min_rev = 3,
+		.level = 5,
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 2950,
+		.diff_step = 2,
+		.diff_width = 6,
+	},
 	.threads = (const struct cpr_thread_desc *[]) {
 		&msm8996_gfx_thread_gfx,
 	},
@@ -792,6 +966,20 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.aging = {
+		.sensor = {
+			.sensor = 29,
+			.bypass_mask = { GENMASK(23, 0) },
+			.gcnt_scale = 1500,
+		},
+		.level = 5,
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 2950,
+		.diff_step = 2,
+		.diff_width = 6,
+		.oloop = true,
+	},
 	.threads = (const struct cpr_thread_desc *[]) {
 		&msm8996pro_gfx_thread_gfx,
 	},
@@ -1102,6 +1290,39 @@ static int cpr_cl_init(struct platform_device *pdev, struct cpr_drv *drv)
 	return 0;
 }
 
+/*
+ * Until the aging sensor is measured, the corners carry the largest aging
+ * margin. Without the closed loop there is no measurement, and only the
+ * open-loop part of that margin applies.
+ */
+static int cpr_gfx_aging_init(struct cpr_drv *drv)
+{
+	const struct cpr_gfx_aging_desc *aging = &drv->desc->aging;
+	u32 val;
+	int ret;
+
+	if (!aging->max_uV || drv->fusing_rev < aging->min_rev)
+		return 0;
+
+	if (!drv->cloop) {
+		if (aging->oloop)
+			drv->aging_uV = aging->max_uV;
+		return 0;
+	}
+
+	ret = nvmem_cell_read_variable_le_u32(drv->dev, "cpr_aging_quot_diff",
+					      &val);
+	if (ret)
+		return ret;
+
+	drv->aging_init_diff = cpr_fused_uV(val, aging->diff_width,
+					    aging->diff_step, 0);
+	drv->aging_uV = aging->max_uV;
+	drv->aging_pending = true;
+
+	return 0;
+}
+
 static int cpr_check_soc_version(struct device *dev, u32 min_version)
 {
 	u32 version;
@@ -1202,6 +1423,10 @@ static int cpr_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	ret = cpr_gfx_aging_init(drv);
+	if (ret)
+		return ret;
+
 	/* Initialize all threads */
 	for (i = 0; i < desc->num_threads; i++) {
 		ret = cpr_thread_init(drv, i);

-- 
2.47.3

