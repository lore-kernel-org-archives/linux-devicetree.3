Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635190;
	b=hzTZXwsVLQ2MA/UTHs+7E/kr9sOzDmabl3+OvlOBw8SrEUJxUDm4mgSpcYW2IkE4c/KD
	 p1xJ4bexao7x3iKvkpMblfmcHH8Fplvr0eGkg4UGONmSSMJ7g6Xh60DJS49XMNmrWSx+e
	 gyLc5axetlkJJ9Fbmi54MG0xgyZOuQSxdE885TVbNEghKV2GWGh6B57kZ/FgpaBvsLYoG
	 XWAQyXTNyizqc3yV51QY7xPhLEInruBuzXvKLuJti+GSyoUc7z0WnRs+DzD8BOxA54HPv
	 YbTPKxxCa3FgJG67rcUbdTExmhMhhtHAZ+6bDUmw0ImXzlf0rlMtb64kPRUnHUevV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
	b=jRBA2lcV2wEAMmYpEZf9nykgGFtPk6C1fEccjGk+EguD61CjKg57n9vvy0FeNuQfylbE
	 3TB5gXX3u496KlnFxrmdLE2hUvyiUQMN2cbF3iTEli7w9GgpoRIZQ51fvHoWQBDGxvu+6
	 TawP2WfEvtaKuFdXnknt+LBFlPvBpRU7tKFHlCd+lCo6UT6XyByZVxlpfhG2lUOj1IaJJ
	 wKXdb1CqwZHjOekRw2pI9HDaNXKeR+e+/E8PAR6bmH/uaov8tqDeIRlQzqKWhvxal76oP
	 P+uMzbyL5IBpCO9WRk7OZ284mygdw2bWsKb6Lf63AJJpTlsusO0CmwLCImTg6AZ4hfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULw54aDo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4jULiTJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A04D606A685
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A04D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULw54aDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4jULiTJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR2YP2145122
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=; b=ULw54aDoJCdRWaL8
	E2hNzbMj9mvKUg8iM+lgbng4bo5OpS4eMlbqjVrd/MjCD5jZtwZDxJHJnzViKn22
	lFUk/xE6aXB+Lq3z7X0/aVQsu0wXw0RbTkoR5ApZNaApk2huizhPvxOwVolhW2MZ
	Qa5oGcBuSnoBJaERzuDbwAGwY1XWjs7woygSiWWvTmkbuu4pae71+13r0Hpjf529
	GuvDEqMKE1F6B3pmYjf0hwFpUsM+390CQAx7cpd8WoB1c6ze/OTNQ7reTZAseZ+F
	AtCky2lJyncJy4+TD0CULt1DolboyZq71t+6Gs8fZq7hNz75iS2lhHausGOoVoqi
	hpvWkA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1ep2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94ff1ac3a60so234243585a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635188; x=1798239988; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
        b=B4jULiTJHncpTR1QBFS9cFQWkmjgpRxI8CZvGZ9RmDGKR0yVGNbpA6HSyQWcDf/hnk
         5sEif3BkrlknPyv2ETcGlCDbml6ITxwAj6Y7VePGZfz8sTCG+uG/2x49wpCN46LmvQZU
         AufsHMFPr9woHOZXkg91+yNNMJpCfkMgSzmsGHnPbxMC7UsiAzkaAU3GwqqgHpBQQ97Y
         w/v0oGTLwh5N2PIbRNROLPDdBFH1GJnvpQIR3pdzmmxVafPqD8pT8qTpAfzi5jJJWclk
         xDbcrD7VTns/gXvMoBpDRmp/ngMBVBYE3vL2EyaXcqvMDaFL5+2E7AyCGU7Clq7TgweI
         le+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635188; x=1798239988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
        b=HhYhmRnJzHkmsAZuEtuaTaJZAFfw1g4P2+RESug3U+PPSFzr4TAvjqXL9vVRd8g4w0
         czEKY6aImyfV/o9O5n5zc+r4ZyBsD0NbFxXVOQWCGtrSne7FHAX5BQHLgeWXNFoU6fMy
         JkqZf9f4oJJKL6tYJHrv3XmAGEKa7rAa5J/Z0sT6li0SV+SAcAmh9b5sXH6dUm3703d8
         huv96T9KH37dlv367yoaG9n0fxmTiLkPYtvn4iUOTs9RUw2rD5NDE8Ly8sVMn5gv4whJ
         /DYeWtg6/HOuI0O4UXeITysEhP5iHAUdxxxd2tNdSoIV42kRkMw/lTPl6N0tszID5/sd
         Hkiw==
X-Forwarded-Encrypted: i=1; AL+hErFlxaccuDtcVT1V1uQPZdBrTdKQQVUGdt4NTH/13sxN95jQHtrpf3AzypXdXg9Ej2ZwvOM0AuZ025en@vger.kernel.org
X-Gm-Message-State: AB4q+uGMv4BwOKJptYA53K4Ip8jHFSp8sUo6F28vYjbubhntYu5DilJK
	nKpW55vcCZFsL/vCUAPgGkYM9EmsLv+03x36scdYshEps7SNK+iyCU6qkmuvbv7tTF3otGmD2Ln
	KzsiGzPCpvtr2UuDS81BEI/fPmd7skGFkRnGqQh/tsHNvsYZulvQRJeKZN1nYhsni
X-Gm-Gg: AZFdTZe5/X+CHMZOkRWKnEwTx40mz0CzRhgP/g7GlE9I48cTzvzy2anJyrVba/l2LJ+
	tDv8QzMiw6qktqJXHAQ40w54hpuEK9lKGfoGda/GipCIlxP9sQNf3kZGxnA23BB2iOR9EPo7Tmt
	qdtyj+8VX6tlplkPyCSziJ96PYHkdcMOiyhmrjprCtQyGPE6UfvVl7xO+1Ggh/G+0SeOgvOqXt8
	b81Kvh2+zFl+pMvmVYblVp1jf7nHGns89m6PAH4n2cDPu610Twcj2mjUp+IGgFTjr0m/NkrsgMT
	CYcbVp6FmmV5zzRpsU1nIsWTADb3L+PAUCAyFRMSmSSDSZljYczvS2QWfYTAZPRZk/J5EvBKfHs
	sYrjOmCJcpC7MdzM/abZqMNmx53A7+yM+V9+vKNbrBUzdHjvEJsAk3RW6Bz+6tfSrc9NWJEQrzT
	EEO1lK/Ofi5mrCd0lwJTzUeM+uImNhDaoUirAHjMzjIEChjYD2Rr1BH83IFjnLOP62JCPdco3y
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr308920585a.33.1797635188569;
        Fri, 18 Dec 2026 15:06:28 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr308915085a.33.1797635187969;
        Fri, 18 Dec 2026 15:06:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:55 +0200
Subject: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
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
Message-Id: <20261219-cpr3-gfx-v16-11-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1998;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jd8Lb37q9OnsShQq78U+mn6GW96V4daOP09QZnIGV7E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwjasgfsm/3fhy2MbKTi+RGz7Y3gmC+ojVGf
 RGAsLRHn4uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1SsJB/0YrC29T05/jwqsYEGh1IM3cxIfP1oL7gUnob3UQnKbHhnftKYcLrdlpI3/YTlLDb4Pj0S
 pBAZgLbimz5KobR3JFMvJiwMzdH4xVEVJLf7qwPilYaoBy9sZ0N+IEDGSxx/sBjUdUTvnfqHPGO
 qMfUfX9+qLiRst+W+2uqxvlGPlISQN86cL8oExxKb44stDqZlpflxeGy+ZkuiF29qbP/cBtNZgE
 iGEZfbLqd7JHE3dpB6GSsjEFcBAOSt+YGmeKfT5cuiqd9vGcRiKcC2GE3xui+98lSp6Ru97Vxzx
 z6OwRDa2cHk5eYKx6qTA00gkTzqz80DA82VdIsvMHw78Gjdz
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc75 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yFs_bUkeSZloGyPmVYIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: NC3BrkEQ3iRfcdiDo5JpohTwnaeeuBlR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX44WRyxjmQACf
 fj2sx/9cKKsfBNgiwIGRZQXFu6c1Yszf/pgDOQEIUSO84Td02KXJUP3g0EaXbS3ROYXdMLpyviB
 X6e8RYxkX87Da4eTV0CJ3jbLT9gENqFzwxwPDSuxGzZQoWIN4r6wTh2HUT/thTQ2P2Xdorh7d0C
 lx7C9M1o1vQbf6Rwb4uOH5S0aIxhOT8JxG00BIbcu50UlTkas13cqQ90U4j/VRiuNKs3RpEzLWv
 haPir+wqq6ZsqzzP4f8wTqwrEjY0OGkrUNy9p2+JqLoYAoDkdcvq307eVeMlBlhcgJHgrH+y3VO
 58Da842ueKwfSPA5gF1au0M4/100+wUFPdW4KV3vf1ZW2xc2UX0JKItC9i84hXb7DD5ZJOpQvB1
 950OTZJTqVq47uCVJxR1/VkdNBzZn1pPwduVOrLjz2Td8vV+6Cx37NqtrMGmHQLnP52yJ5zBV/V
 9V2CcWtHf2rrQNKdE8Q==
X-Proofpoint-ORIG-GUID: NC3BrkEQ3iRfcdiDo5JpohTwnaeeuBlR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6pUJ8qBwpyhc
 rZ60+3O5tAzkWE5aMd0gpNapJiEIHESgo/fkrk7Ufgcu4bwx2k+lW8VNb+sgT2CJVkONKELKHXv
 rNMMMpEge1X5zHWB9CYuAyQLUR47X7o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Drivers can read the SoC ID from SMEM, but not its version, even though
some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
do for the GPU rail.

Add qcom_smem_get_soc_version() next to qcom_smem_get_soc_id().

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c       | 23 +++++++++++++++++++++++
 include/linux/soc/qcom/smem.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 78b9d8b9229b..a5129cd6ba6d 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -879,6 +879,29 @@ int qcom_smem_get_soc_id(u32 *id)
 }
 EXPORT_SYMBOL_GPL(qcom_smem_get_soc_id);
 
+/**
+ * qcom_smem_get_soc_version() - return the SoC version
+ * @version: On success, return the SoC version here, with the major number
+ *	     in the upper and the minor number in the lower 16 bits.
+ *
+ * Look up the SoC version from SMEM and return it.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int qcom_smem_get_soc_version(u32 *version)
+{
+	struct socinfo *info;
+
+	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
+	if (IS_ERR(info))
+		return PTR_ERR(info);
+
+	*version = __le32_to_cpu(info->ver);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_smem_get_soc_version);
+
 /**
  * qcom_smem_get_feature_code() - return the feature code
  * @code: On success, return the feature code here.
diff --git a/include/linux/soc/qcom/smem.h b/include/linux/soc/qcom/smem.h
index 3249cbd2016b..98908e426e2f 100644
--- a/include/linux/soc/qcom/smem.h
+++ b/include/linux/soc/qcom/smem.h
@@ -13,6 +13,7 @@ int qcom_smem_get_free_space(unsigned host);
 phys_addr_t qcom_smem_virt_to_phys(void *p);
 
 int qcom_smem_get_soc_id(u32 *id);
+int qcom_smem_get_soc_version(u32 *version);
 int qcom_smem_get_feature_code(u32 *code);
 
 int qcom_smem_bust_hwspin_lock_by_host(unsigned int host);

-- 
2.47.3

