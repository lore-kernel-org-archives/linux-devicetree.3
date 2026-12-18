Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635254;
	b=3qDkA6UFw1tdb1GKoQK+/CIJRkv1UABo5jr3fkfEKezSizChohSBdfoXohD0zCKBlPVD
	 MYoyPpfGredF7Bl8acgv6+ajbPnd0Mh1p6E7Qbo0I6oszonU+WP7QnjZZ6aHmRzvhbFth
	 YpwerfDy242wq35ySCntcJtKSfnPMENAVPvkY5lbr761hgRp+p0F0xEUq12B4s+4IbqBQ
	 XuqGgfLMJdugOqX1A39dCg1xe+sb23gUuhrP8QuAEaYmlmMBDTjvZGVKJ8AAKflqF/bQl
	 MSTcuTRq5pcg7i/072zDedjExGmFJB84siLYRCy5/SYKb3FvjgDORUjQRLD+DrjRRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7ebR1EARDgpZzjKO/QnsP2tUZR6DMRYGDBmbnm9lY0A=;
	b=J5Cvw17Zkkrax85Od1h59YllVPp6/QGsMcv3wABY2pkA9FA5X5nGFI6PQl/airUE8489
	 e8cEHGio+mx0F4iL4gPyk28Qm0PZahqUbv50ChrknGeoT3meTU6Q/n7DNT/NUa1JK/FUX
	 yMpdLstpBx8OEwUGi5Lpu5wwqW2LOIx72hwHy6pmL6WP/v/RcS100k/s16oppeBVTOsPw
	 HXjRyfqrOH/wXNfrpQhmUVgWjhDaxLmthN88wA0GuyFhLiuW5aH1yD2fbpgn+rek57RGi
	 lwA1Wcun9lrZeY9OzwoZuSEI782OF0YKXbQWsOAniNvstB2cnjl/AWHUfcfnLO0l9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSvBSSt2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SviJvQu2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0785C60A261B
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0785C60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSvBSSt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SviJvQu2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIKqeeS786597
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7ebR1EARDgpZzjKO/QnsP2tUZR6DMRYGDBmbnm9lY0A=; b=MSvBSSt2Knz/Co10
	VpBQWmEch1Y5VuZSMjRKLY3Fl9QO6SSf5URvI886S7hV8/PSVL/1YuwYpGI44dHP
	Xopo1TfNJ+2XKc6tp95IGlK83aVtsg2KEwJqupkYv1Nw/8EnK/KK1Bh07epsd2Ym
	g4CdWlkj2czP7V1mP4P9A0nemehQkH0HriBN9I/MFmMCYYVAUSq3WWGBdosXjoVV
	gE58Oe5st6i8hVmYR5lv8h7vp4eNyy2b3nAwp6FWxwRIkdQ0o66DpL4f+ZLNWs0v
	Cazk4+VYjARHeu+LTJqxTK908xFA+SHKS4RAtn3mpy+gCuBuJ6/B/c6NjBpgEnRt
	eLxzkg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0cn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so519554485a.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635251; x=1798240051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ebR1EARDgpZzjKO/QnsP2tUZR6DMRYGDBmbnm9lY0A=;
        b=SviJvQu2CPQABif2V6bB58pL+h3SSHF1Ek7UVqWF68snJl2iR9UCAfDFtZhUQSEs4m
         TUj8j7KO3VmjSjmij5f0IricVfQTMM1onD7IJ9tBVCB+qD1vVi28lPDITb8wYt4vh9KM
         UuyP6URnhKH46FVQfLkB7Y8zmebne4CeZyfRbuDG4jeAr9xb4/IBgXGJUHyqRVAEiy4K
         xD1L5h+0sCEukXp12KsePFhiJ4WNL6xyldMIKke1r7bHqc/LbkJaI4wUyiP2doLU6euF
         zwVyAryoKyKN07scmcI3yt+M15EwB59eJPlK7OWa1wCYBNwjl2SqCbUQAjzY9aV5hFh4
         T3Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635251; x=1798240051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ebR1EARDgpZzjKO/QnsP2tUZR6DMRYGDBmbnm9lY0A=;
        b=LV6qqDsPFCbMCUsXG+3zaxgl1bl45AFpiZwOXOrkcawvpF0OaItJMi3/MUdmLa+CcT
         QR4L3CXcKBPGtQn2CayUwAJZtCGSE/Bn31Axwh0N4SUqGcpxXV9ndshgLMfLz1r5kMsP
         w3xBWLeDd/MMRp0dNJbnrTb43LlvBB5RGMdsm5xGYglkfN4ykyQhSKs28JqSKzgi5gWS
         v3ugxunZuf45+Tqh+NqaA8sR8X5YfxNaKL4B+5Sa5iOKBYeN/dyrfitcmNV8yP1pU1lQ
         cqDJNemC+4CZcUpHfsC6Uxp43FibSZBlcObACGlrnSFodNFYR1IB5rLfKFdTgeYa5MyD
         yM2w==
X-Forwarded-Encrypted: i=1; AL+hErHojm4bRBWmcO5Igg9DsggBDx6leNLL3Pjqt4535Vny8tmqIVxAbqLrOAGRm+GjpBy8Avuy/2wRJN/w@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Nk4EaE74Ie7Z2RHwrbup4EKyo9/GFMRjQDr6jl5fPulHcb21
	k27NdJHBjwwuk0MdIyWf1JSTcvb7RfOMCQvgABccCt0iuBKmwu6mw2OUpr3vDPogndxCq7uLmuq
	f92YtjKTsxL/8hS2OKhsZve8qzdDg/+8TmXGjN6qG4X8QmmIFjLMp8NS/0f1m6nZK
X-Gm-Gg: AZFdTZfwXk6dm3pV9/E9VT2zwuHjQ0LNldYDD1AxfB2dtAAQz08iuczlzeCq8hAUxct
	6DToYyP/nAm90dEsf1vh7DlcAYqAiGFGOkQL60uBeHX/XKErcMwtm9CfND6hfNYN5QrOEuqiK0O
	ZSQDSmZODwtmzXgbGkaWWlm3PgUj/B0hN8nPgpxf18Yu0kiw4t+CKDMdY0IBcL8a3s0IwHOFdbR
	aWL/oQYkd90uddeM7B5yJS+++d7OQSsM0Qlvm5I2oPvFP553uRYbxLjfLcGDQBsEKMGp1C0zyDm
	9QCKFp/VJkMZEEaV8PkMQ1bkKHQEflXh3B90wbr9l5QAtGonLyLeRaV6iQ+jLC6xBge0Q+VFBoP
	Q44Jw3Hwycv5XaAf3IFJguC3odY1MPrthEiNEQLmX7jZqOVMD5Sgs5CJ+WJ1T9NAym6CO2zWOqc
	VaiVxx/V9bc+Ien6ZZAVBZruQYbnkqojSN5foYCtNh9h5GULQtAaxT5hIt1FUHYxbq3aVW1eFE
X-Received: by 2002:a05:620a:44c9:b0:949:615d:c79e with SMTP id af79cd13be357-951e05afb15mr5455585a.53.1797635251025;
        Fri, 18 Dec 2026 15:07:31 -0800 (PST)
X-Received: by 2002:a05:620a:44c9:b0:949:615d:c79e with SMTP id af79cd13be357-951e05afb15mr5446385a.53.1797635250463;
        Fri, 18 Dec 2026 15:07:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:17 +0200
Subject: [PATCH v16 33/70] pmdomain: qcom: cprh: add SDM660 support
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
Message-Id: <20261219-cpr3-gfx-v16-33-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8366;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=95EvHBQSsZREby5ne+gHsEnx/2xFPE2FuT3ftQ1oC+w=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHn0np8pnbTYdKZEfDP8oc80S2vqz8mPXgg26VtJ7E
 nhsZU93MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAi6z3Z/6nVszi1+rD2rDLX
 /MSSYr50T/aMpuI7E09LN1xYF3+r2PxbtdWNq3X7hOao212fEF087Yf/G0mHyD13Jgcc4Xxapnx
 +x1et91cb5MMFBNjjr8pazLWKDpax2/57rZnLtDfh1VkC3G5xS2R1HWTc7k2vZGXsbtzqdPLjP8
 Y/wc8Co1fOq2Ow3i73ozziQ/2sXi07sVnqmnmXjIzlNKbwczX+tBGZsWK3SfmVr8EPIvb7fuS+U
 t8p2p9TzPEoRj1+j33hx92Prl79wa+W6GFt//K57puiputHHcSKe9q8uC42yWwrNjs9Yaeyz9zc
 PXzst8wNCiRTjluWt07u7fr7KEEj12d/juj2FO/co1EA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25bcb4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=XKU3G4diiF9bgiwCmAEA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: MpUGwpt1wCgZv74w_4gPZwBtFw3g5vbZ
X-Proofpoint-ORIG-GUID: MpUGwpt1wCgZv74w_4gPZwBtFw3g5vbZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7A7MKTRMIpVU
 i8DnVZEmDa7klLQRJIwonDEw7VFX7PRJxrBC8FZcl6Bcc5CR8jzaTLF5i1X4RTu8QKD9N57WLKj
 F0jyZjCg0qGWMH+O9gCuf4YzHbMl68Jh5eM2KBGHs5R+x/jmWYqT7gxodp44C9XFxfx4AlpsxL0
 rkkcebHT6ShNbuejleEV8nNKTi+mc3B4+HoZ+mSHtFm6oqZGDGY+96a+Mj/BK8L1BXWx5Q5834e
 Q2DibUGdUEbY7a0Pp7j4Szs20pkPpCnzA5+UeeAL+WvBI45lgECD12/th6vIRd7hwj+1+6YIVCG
 tETMsI7X1bWImF0za1Gd7ARor69zlQ7t2Q2fJLP9ELiCN5Xxwio7i13oZ5DbF2lm842JxAglst1
 FRqYSDBJ4YkxhKAWT9LW4nIgu/aRJpLaXKSECb27j48vp7r2WXAnWPXFPPCl72xFcRTpUE6ViY5
 ZxWpqbgVk8JiTr325ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5JQC4N3S3C6Q
 EiR3Ktv4wr8Ld72jFVBBFzDJy0F/WiCVGcKZxxsJwVCP52qu4F7geI1Y1iEvt0UApG9GLoT2NZH
 GujXG5tplJErKdsaCwFZyIPzyF6BycM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

SDM660 has the same CPRh as SDM630, but with five fuse corners on both
clusters and its own reference voltages, adjustments and performance
level to fuse corner maps, voltage limits and fmax frequencies. The RO
scaling factors are the SDM630 ones.

Add the SDM660 description, taken from the vendor configuration.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/Kconfig |   2 +-
 drivers/pmdomain/qcom/cprh.c  | 243 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 244 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index eaf847b42bcc..04ea5b918afd 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -32,7 +32,7 @@ config QCOM_CPRH
 	select QCOM_CPR_COMMON
 	help
 	  Say Y here to enable support for the CPR-Hardened controllers of
-	  the CPU clusters on MSM8998 and SDM630.
+	  the CPU clusters on MSM8998, SDM630 and SDM660.
 
 	  This driver computes the CPU corner voltages from the fuses, writes
 	  them into the CPU OPP tables and hands the CPRh over to the OSM. If
diff --git a/drivers/pmdomain/qcom/cprh.c b/drivers/pmdomain/qcom/cprh.c
index f1ec892fa8c3..7c5aa6c0fc84 100644
--- a/drivers/pmdomain/qcom/cprh.c
+++ b/drivers/pmdomain/qcom/cprh.c
@@ -1632,6 +1632,248 @@ static const struct cpr_desc sdm630_cpr_desc = {
 	},
 };
 
+static const u8 sdm660_gold_level_fuse_corner[] = {
+	0, 0, 1, 2, 3, 3, 4,
+};
+
+static const int sdm660_gold_ceiling_uV[] = {
+	724000, 724000, 788000, 868000, 988000, 988000, 1068000,
+};
+
+static const int sdm660_gold_floor_uV[] = {
+	588000, 596000, 652000, 712000, 744000, 784000, 844000,
+};
+
+static const int sdm660_gold_range_uV[] = {
+	40000, 40000, 40000, 40000, 66000, 66000, 40000,
+};
+
+static const struct cprh_speed_bin sdm660_gold_speed_bins[] = {
+	{
+		.bins = BIT(0),
+		.fmax_khz = { 1113600, 1401600, 1747200, 2150400, 2457600 },
+	}, {
+		.bins = BIT(1) | BIT(3) | BIT(4),
+		.fmax_khz = { 1113600, 1401600, 1747200, 2150400, 2208000 },
+	},
+};
+
+static const struct cpr_thread_desc sdm660_thread_gold = {
+	.level_fuse_corner = sdm660_gold_level_fuse_corner,
+	.num_levels = ARRAY_SIZE(sdm660_gold_level_fuse_corner),
+	.ceiling_uV = sdm660_gold_ceiling_uV,
+	.floor_uV = sdm660_gold_floor_uV,
+	.range_uV = sdm660_gold_range_uV,
+	.speed_bins = sdm660_gold_speed_bins,
+	.num_speed_bins = ARRAY_SIZE(sdm660_gold_speed_bins),
+	.controller_id = 0,
+	.hw_tid = 0,
+	.ro_scaling_factor = sdm630_gold_scaling_factor,
+	.ro_scaling_factor_common = true,
+	.sensor_range_start = 0,
+	.sensor_range_end = 9,
+	.init_voltage_step = 10000,
+	.init_voltage_width = 6,
+	.step_quot_init_min = 12,
+	.step_quot_init_max = 14,
+	.num_fuse_corners = 5,
+	.fuse_corner_data = (struct fuse_corner_data[]){
+		{
+			.ref_uV = 724000,
+			.max_uV = 724000,
+			.min_uV = 596000,
+			.volt_cloop_adjust = -22000,
+			.volt_oloop_adjust = 16000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 788000,
+			.max_uV = 788000,
+			.min_uV = 652000,
+			.volt_cloop_adjust = -9000,
+			.volt_oloop_adjust = 27000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 868000,
+			.max_uV = 868000,
+			.min_uV = 712000,
+			.volt_cloop_adjust = -7000,
+			.volt_oloop_adjust = 39000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 988000,
+			.max_uV = 988000,
+			.min_uV = 784000,
+			.volt_cloop_adjust = -2000,
+			.volt_oloop_adjust = 39000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 1068000,
+			.max_uV = 1068000,
+			.min_uV = 844000,
+			.volt_cloop_adjust = 11000,
+			.volt_oloop_adjust = 20000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+	},
+};
+
+static const u8 sdm660_silver_level_fuse_corner[] = {
+	0, 0, 1, 2, 3, 4, 4, 4,
+};
+
+static const int sdm660_silver_ceiling_uV[] = {
+	724000, 724000, 724000, 788000, 868000, 1068000, 1068000, 1068000,
+};
+
+static const int sdm660_silver_floor_uV[] = {
+	588000, 588000, 596000, 652000, 712000, 744000, 784000, 844000,
+};
+
+static const int sdm660_silver_range_uV[] = {
+	32000, 32000, 32000, 40000, 44000, 40000, 40000, 40000,
+};
+
+static const struct cprh_speed_bin sdm660_silver_speed_bins[] = {
+	{
+		.bins = BIT(0) | BIT(1) | BIT(3) | BIT(4),
+		.fmax_khz = { 633600, 902400, 1113600, 1401600, 1843200 },
+	},
+};
+
+static const struct cpr_thread_desc sdm660_thread_silver = {
+	.level_fuse_corner = sdm660_silver_level_fuse_corner,
+	.num_levels = ARRAY_SIZE(sdm660_silver_level_fuse_corner),
+	.ceiling_uV = sdm660_silver_ceiling_uV,
+	.floor_uV = sdm660_silver_floor_uV,
+	.range_uV = sdm660_silver_range_uV,
+	.speed_bins = sdm660_silver_speed_bins,
+	.num_speed_bins = ARRAY_SIZE(sdm660_silver_speed_bins),
+	.controller_id = 1,
+	.hw_tid = 0,
+	.ro_scaling_factor = sdm630_silver_scaling_factor,
+	.ro_scaling_factor_common = true,
+	.sensor_range_start = 0,
+	.sensor_range_end = 6,
+	.init_voltage_step = 10000,
+	.init_voltage_width = 6,
+	.step_quot_init_min = 12,
+	.step_quot_init_max = 14,
+	.num_fuse_corners = 5,
+	.fuse_corner_data = (struct fuse_corner_data[]){
+		{
+			.ref_uV = 644000,
+			.max_uV = 724000,
+			.min_uV = 588000,
+			.volt_cloop_adjust = -32000,
+			.volt_oloop_adjust = -4000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 724000,
+			.max_uV = 724000,
+			.min_uV = 596000,
+			.volt_cloop_adjust = -30000,
+			.volt_oloop_adjust = 4000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 788000,
+			.max_uV = 788000,
+			.min_uV = 652000,
+			.volt_cloop_adjust = -29000,
+			.volt_oloop_adjust = 7000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 868000,
+			.max_uV = 868000,
+			.min_uV = 712000,
+			.volt_cloop_adjust = -23000,
+			.volt_oloop_adjust = 19000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+		{
+			.ref_uV = 1068000,
+			.max_uV = 1068000,
+			.min_uV = 844000,
+			.volt_cloop_adjust = -21000,
+			.volt_oloop_adjust = -8000,
+			.quot_offset = 0,
+			.quot_scale = 1,
+			.quot_adjust = 0,
+			.quot_offset_scale = 5,
+			.quot_offset_adjust = 0,
+		},
+	},
+};
+
+static const struct cpr_desc sdm660_cpr_desc = {
+	.num_threads = 2,
+	.apm_threshold = 872000,
+	.apm_crossover = 872000,
+	.apm_hysteresis = 20000,
+	.cpr_base_voltage = 400000,
+	.timer_delay_us = 5000,
+	.timer_cons_up = 0,
+	.timer_cons_down = 2,
+	.up_threshold = 2,
+	.down_threshold = 2,
+	.idle_clocks = 15,
+	.count_mode = CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN,
+	.count_repeat = 14,
+	.gcnt_us = 1,
+	.vreg_step = 4000,
+	.vreg_step_up_limit = 1,
+	.vreg_step_down_limit = 1,
+	.vdd_settle_time_us = 33,
+	.corner_settle_time_us = 5,
+	.reset_step_quot_loop_en = true,
+	.threads = (const struct cpr_thread_desc *[]) {
+		&sdm660_thread_gold,
+		&sdm660_thread_silver,
+	},
+};
+
 static void cpr_pd_detach_dev(struct generic_pm_domain *domain,
 			      struct device *dev)
 {
@@ -2097,6 +2339,7 @@ static DEFINE_SIMPLE_DEV_PM_OPS(cprh_pm_ops, cpr_suspend, cpr_resume);
 static const struct of_device_id cprh_match_table[] = {
 	{ .compatible = "qcom,msm8998-cprh", .data = &msm8998_cpr_desc },
 	{ .compatible = "qcom,sdm630-cprh", .data = &sdm630_cpr_desc },
+	{ .compatible = "qcom,sdm660-cprh", .data = &sdm660_cpr_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cprh_match_table);

-- 
2.47.3

