Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635211;
	b=Vkte6lR81X7Mu8io7n/LeqIX93ONUQL6TQJVvMUHMyxFywvTA61Cuieig/sbt1fQ6gna
	 TctkMDuTmuDvt3Ex44fFj3o6GQ+hvcFFWVZyTVDXxx0qF9smfM1eWapGBJtEoxX7fhDko
	 PbqEf05tGqiFVzLIrTbHV+hO60vGesoGiy6pfhPBFmZSmR6T4UmgiuiqIyxUZ8XxJtdAd
	 v2I4/KsFGeQcQmKXQUTM9qiI8yZ3nw6EGK4tBn0OhxJHIGy8qkkrAWr/09uAouoyAelTJ
	 HvRqYFmBqhzfqKKoHstwb57LPq7B21XBIJRO55asqYaUdWO1TCLJvYjH4gOgWxRy2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
	b=VZfFESyOrDmJsLnSBhTMyTj+muhnsw+nqua0FmMbxpSTx3wWg0WjNUSh5AgxbWDhDdpP
	 pDJPxyT0BiPPN72nYvLWvHGNcp/QBdLctJAlOziu6IzOqwcvNExl1FkWYqNA/7sxE/j7T
	 1HyhI67+qgNPrLOCb6xSSHKParbCFv+LVWEHSD/eXzs4/9zH9Lqmi30/4l9TpiPIbCw6y
	 gMXFL2N6LCXc+FmOV341AEK/Kg7bbw8nn04fYJhAdYI/QD6l520VjkuvoAJdS6sY95R7l
	 LPpxxixI8kG8oMeZUZlBVv2LEtuHXtWDXz/xCM8Ewl7L0JmWrbfOrKdoL8KyWfMIE9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7Zuemiu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQROwLtT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C08606A33E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C08606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7Zuemiu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQROwLtT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXOh331598
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=; b=V7ZuemiurZUeRmhh
	c2VRHzMKxX5GIbR41Gj+FxjOtAsqbJdXvc2ZxI9JNGhLRZi4JZK99/ZsrNJxWia/
	x3YpYFFwRCL3UaNd+RBlUD4hNCMAW0MHrTJqEmOTVCMx367ZwtHFowmYGbeFKPPa
	AFPjChhNbQCC74u8EwqQLm1XhlZjSLq0nrqdGDGVPKbcs7+fmRAVwY0b3V6zMD2k
	oP7lpU8IfX0Rlwg9BXr6xMCy/xHbcV+nhNSBKl3q5z8PBNgJz/UPQr8fdhaN+wvC
	Wf95Q3Prk9DRUJdyqYpieV/AfFtyx6ym7RiJfxTm3/JsvarhhCyQI6cSmvD7+3L9
	V6ghoQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so500847385a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635209; x=1798240009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
        b=fQROwLtTtwlP5U4s6Bd87E6SeR/4SMqny2bARFnZg7Coz8Dp1X26HAeGYb9LML2EwA
         4+miVw2t8biQAlsAqOwNPbgxFI8HOLCcOcDBY+DbH5vypwV+VKKcA+wlIkmlsbETy4/F
         yE4duzbM5j/wolnshNGEPdFO0OA8BQVl8kj20Sn9GqdLgZqBmjYOBuiXfRoYkHbwXKd4
         WQk9adxGPaI8VCPocOPCYPbUXhdagX7pEsbBTuedIEDEpVUbovSIsdPwWcXfqsuT8cWR
         eLKoJyhuzMi2vFHaBx3ZbiY80ejhE16YOExQd/AnsSdgW/LprAjH+zfCqiRlbsFhAy5h
         a1Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635209; x=1798240009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
        b=MMZHjWRtltlAy3wTu3Wuc63xmywA8BOYKFZ+0cPC9PRgTugng1FnGZf0o6pkCwcju9
         gbwSjMzT970TK5BIqqgWc1ikmC6Rid5eL+4ZuubzzeRJhsP0/Ma7z11LUXT3e1PvKqnN
         ups+NWHeaEKFMZFLkcgHIA7VZNWwDfVEUoBGdVVVLbPnFMml5/fIwN6pBil8MPA+DZ2m
         WXpzdS/6cp6O69j++QFk5W+yKgv3a43caZOaS0WZHEAD4Bs801T7Ahw7IY/8idcR/J2t
         h3ddXWRK0UkmVQBTR2BIC0s9SPJZhWUZFxfqyPUjiWTMburB0hJ4iTCPHX0qD4YuHK6R
         Qqlg==
X-Forwarded-Encrypted: i=1; AL+hErFSMlGiG+0faQIhgCi5LasJmuUQVb/oXhA0gnVRwCk7CxzuOSF+9ZRqH2wB8z/U5j304/O+Zg9F+wWJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEZbxVD8ptrfRI462Y/b+VI3rcFPM6YyD7Wau0hhIlWsIyrQZPv
	21qETgjnO+dezPbH4LHBbXHdDJG8ux+WF3oi6/NzCll6u7bwTDZeitOvIQ4BL9bZs3Mg/VfEaiA
	GYGu3/kAHkSebE6rT3ohuXunM5g/SGBdpb7JNyK4CyWQ1fBIX2N5SEIPHFdz7kEvd
X-Gm-Gg: AZFdTZfKtt2yKlp7m3fk9K58MbakorwAqpp15G4UcUGadj+DJfRQcHb60CjLrl1uZkR
	PeNAqYuUSNNLp7lTxUcc00lDHg1bGgToGjLSFBio4BctT2Ptxty79Mo+3vEnIc0giUgUyj0KuOL
	6pXtnvp17xasvFn+5OD26WMgpSmDpExiRprEVS5xUrHwWjmAcaihkztjFdmN7zMxUFW+5LU1TVk
	whLQtTjQ7dNZwPz6ijzVnD3eHtiUahnVWqAkLchEyNTWcuf1aNcOn0OrdKmKzeo4YenM7CdX294
	g90Lc9L6CC6p9jywVRA/apmh1bps9ngIqlf1QwUfKIHeUb6aK2/Hb3AbkfQcnyKXmp9cAcU/ydM
	ODpXnBf8SzZ5DGe4tP4hToxvfozmEaGq3/vP/6Yt/RyQ/7rD7VEbX483Lyj86m+l7xmihbaBaYx
	cIK2zO2TyhDWx4SPRrhyGgzD8my2fS9GvGxpUE/pwEs7h30MRWK18bviiKOw4QcckTEtrNpHB8
X-Received: by 2002:a05:620a:c44:b0:94d:81c9:82c4 with SMTP id af79cd13be357-951dc91a320mr10243685a.26.1797635208611;
        Fri, 18 Dec 2026 15:06:48 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:94d:81c9:82c4 with SMTP id af79cd13be357-951dc91a320mr10235485a.26.1797635208040;
        Fri, 18 Dec 2026 15:06:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:00 +0200
Subject: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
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
Message-Id: <20261219-cpr3-gfx-v16-16-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7586;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wnzGcBrEIk5sqR0fJSIIjL5+Sk2/N5q9sY2ZTCZ7RXg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwmKikmvDQc2S7Zv/lAdBsfWh8E4Yd2ugEzq
 tG/SgYqCVKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JgAKCRCLPIo+Aiko
 1Wc0CACF1DG+Q7kpvOw7b3Il1yuwfjIeGYwmPNxG9nm9MExeTN5aA+zILtdYMFxXY3TkjAv9A3e
 fzF0SQ+3Wx4/oaBXGVg1fEny0IxWx3+rFmTs2DzmFZlfLYxDY0tUc8N4r/pSh5QEXWffmtgZ3Cw
 641sfXZD/nxA3sahVyXlSPl8KIz+/zu7fnjDF8w3iwD6Svg28Y/Ige5mACVBAl8/pj0X6DOj4IE
 83/x782sl/bzpYosELE3ia1osyd0kCKcKlFpYJ8TNvfhc+26vXpOoic03Og7W32F2u7bF5CBPIC
 YDn7JctkZp+dXzHHjbHCH4GwNqby2ZDu+Q8EZRiQjZMICCrp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: KtEj7aNFQdvjdtXhOFo6MWmNcAdip762
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7621KJV8jGCW
 M51wrazYz8+r+PEPfomeBmJ1uzaEyqotNacj/ZvKWdQu4OlUe0OQR0hMrydsKkHBU2BNfovTSGQ
 6ED/FmK7czVbaB1LwanbnnAstYOEn2o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6F6mVo8WnqSu
 FMbtoTE2RgCDOB7yFgahDdOAbqR1ht/WhpZ9WIeOhKCEAPwayLoHXL/IyiXfGG1+h9FTMF0dNUF
 Kx7VV6WDfz9EqtDRrcwIbMWX1nxFMxo0k3KiOIsnGlkFZIrg8fqrg/BhsiRZxvoxlZikgtNvbAK
 AaoHvUVuVvvgyKDO/R2JhcFeJ7LK4NkTTrED8Cqg4N46ueotiPrXYg4Gl3zwHCLTF5goq8iiK3w
 nqBl+2fRSMZkstlibkHnTkb3OZfIBUHNX8OP3tGTNs3qULo6ETktw+Aeu06upOrQDzxfBA0M1dO
 rQOthy2b6U+IO/74m5D1uUxqnW7Ns5b27zt6aP+1OiLJpXb7YiRSO/47o7xqe7+OMVbj0pYLirV
 vYuy9PRlzCOmzFl2VVg2fYt6ionrvlovdNF5J/y/Ky9iVi+yFUg/gyxfkNvROMevCRVxJq8ijdP
 NDUy8TS5NC2P8ehcwUg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc89 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ejYalVLd6710kaiIS14A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: KtEj7aNFQdvjdtXhOFo6MWmNcAdip762
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

Besides the CPU CPRh, MSM8996, MSM8996Pro, MSM8998, SDM630 and SDM660
have a CPR controller for the GPU, which the binding cannot describe:
it has a single register region and its own clocks and fuse layout.

- MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
  bus clocks. They fuse the speed bin, the fusing revision, four
  initial voltages, the initial aging sensor difference and closed-loop
  offsets for the SVS and Turbo fuse corners.
- MSM8998 uses a CPR4 controller with a single clock. It has no speed
  bin, but fuses a limitation, a force-highest-corner flag and
  closed-loop offsets for every fuse corner.
- On SDM630 and SDM660 the GPU has no rail of its own and runs from
  VDD_CX through a head switch. The controller is described with CX as
  its power domain and no vdd supply, plus the TCSR holding the GFX
  memory accelerator selector. It fuses six fuse corners, offsets for
  the top three, and per-corner LDO enable and LDO closed-loop enable
  bits, since the vendor kernel closes the loop only while the GPU runs
  from its LDO. The SDM660 controller is the SDM630 one.

The MSM8996, MSM8996Pro and MSM8998 controllers set the GFX rail
voltage and run the closed loop, so they require the vdd supply and
the interrupt, as well as the memory accelerator selector.

Each GFX controller provides a single power domain, so it takes no
power domain specifier.

The TCSR holding the GFX memory accelerator selector is referenced
as acc-syscon, as in qcom,cpr.yaml.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 171 ++++++++++++++++++++-
 1 file changed, 164 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
index cc26bddd0b01..0c5462898a12 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -19,12 +19,21 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,msm8998-cprh
-      - qcom,sdm630-cprh
-      - qcom,sdm660-cprh
+    oneOf:
+      - enum:
+          - qcom,msm8996-cpr3-gfx
+          - qcom,msm8996pro-cpr3-gfx
+          - qcom,msm8998-cpr4-gfx
+          - qcom,sdm630-cpr4-gfx
+          - qcom,msm8998-cprh
+          - qcom,sdm630-cprh
+          - qcom,sdm660-cprh
+      - items:
+          - const: qcom,sdm660-cpr4-gfx
+          - const: qcom,sdm630-cpr4-gfx
 
   reg:
+    minItems: 1
     items:
       - description: Register space of the CPR controller0
       - description: Register space of the CPR controller1
@@ -33,14 +42,22 @@ properties:
     maxItems: 1
 
   clocks:
-    items:
-      - description: CPR reference clock
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    minItems: 1
+    maxItems: 3
 
   vdd-supply:
     description: Autonomous Phase Control (APC) or other power supply
 
   '#power-domain-cells':
-    const: 1
+    enum: [0, 1]
+
+  acc-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to syscon for writing ACC settings
 
   nvmem-cells:
     description: Cells containing the fuse corners and revision data
@@ -72,6 +89,146 @@ required:
 additionalProperties: false
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8998-cpr4-gfx
+              - qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        '#power-domain-cells':
+          const: 0
+    else:
+      properties:
+        '#power-domain-cells':
+          const: 1
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8998-cpr4-gfx
+              - qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        reg:
+          maxItems: 1
+    else:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          maxItems: 1
+        clock-names: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+            - description: interface clock
+            - description: bus clock
+        clock-names:
+          items:
+            - const: core
+            - const: iface
+            - const: bus
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_aging_quot_diff
+            - const: cpr_offset_voltage2
+            - const: cpr_offset_voltage4
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8998-cpr4-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        nvmem-cell-names:
+          items:
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_force_highest_corner
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_offset_voltage1
+            - const: cpr_offset_voltage2
+            - const: cpr_offset_voltage3
+            - const: cpr_offset_voltage4
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        vdd-supply: false
+        power-domains:
+          description: VDD_CX, which supplies the GPU through a head switch
+        nvmem-cell-names:
+          items:
+            - const: cpr_fuse_revision
+            - const: cpr_ldo_closed_loop_enable
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_init_voltage5
+            - const: cpr_init_voltage6
+            - const: cpr_offset_voltage4
+            - const: cpr_offset_voltage5
+            - const: cpr_offset_voltage6
+            - const: cpr_ldo_enable1
+            - const: cpr_ldo_enable2
+            - const: cpr_ldo_enable3
+            - const: cpr_ldo_enable4
+            - const: cpr_ldo_enable5
+            - const: cpr_ldo_enable6
+      required:
+        - acc-syscon
+        - power-domains
   - if:
       properties:
         compatible:

-- 
2.47.3

