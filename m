Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635268;
	b=x835c0cF8k1flU8MxdxkKbOhh9gLduuiYl7wAB3VN305BXWZAwnstIkuqEEiuPQnV5Dn
	 MBA5v1rOzMTa08aVez11DejirmwhyRFAJjD1mhQPRAbedosZSncpIjC/bkPMMN5ao0cNj
	 4haPwAEEbAlRNcdg24F0xV8Iy+jOe8l0KWB/iu7vXEGOzjOknToJKO/nMp6gSfiPPPwYL
	 VD9Izjg96XEQsfVMaQgxAU0pQL7K3cqcPJVG3Jyv8ZYDlefj6OMZ61QHanMmUUEDXrNV+
	 CaTo5l32eihkPcA5lnMPKMFJp8t8/g9gsMlmCREaFHBL52LPpqVBozOxOsPF+KuWD2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
	b=E8GgeHgu5migbBQOZTzrQ0t2HgtsX72GSdsscudiArDIEC1u/Za1qDYTsjSg/BPd8NH6
	 07l/o2jx+dtqaBWHO0Gn2EVbYsVS7EsxrJ/ldUI6BHKZHPIJNItyoqgNCXjbR0Heg3cMo
	 r0wi+mLC+dLUjWkPL8MdXSEMyAKyWSXTDnhUaD1SnbLaB9FzjjN1GG/PEuLD5a9BIsdDP
	 J0DzAljR6CQrGjryU3Xp1yZNrADBaFfmjOsMRkP5VP/9hjSxfQJoq0vygveJVQxkec7NC
	 PzXjH7ns+ZZXJh+XzzYjl8C2/pf+pJlVvAYEF3ZZADkZoLTCVDyZR05QNl6O86TxDuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TthcdL1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlUi4fnt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E0360A5BC9
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E0360A5BC9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TthcdL1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlUi4fnt
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQfBi665666
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=; b=TthcdL1QPMLLaFEd
	K9ixzosaHQT199Y8gvzm+RkfI8tR6ijqxSby6yA+m2irKkP/uUDC0GiFoWd2RbTu
	eqErJhjd3d1Bv3SQaqsP82fQgdN0oIrFfGc1qCupTa+uUJDkHB/8evb2xhuVlxq1
	0H6GAhZ3M2hpe5XynyZ7bOucS8BJ2Q1Fx6+mQyI8QToLAvugJCN0aq9UNVzpkhBM
	mENr47HjZe2WGvmmwYspN7R+1t8C8/X/yq5/cSAaT3UZY9fD0URkOPyKaG9jzdql
	sWfh7SCQKDLHq3Gboc9vXo0MxsZno6jpZNsVx/vHZWjNzf03kV6lkvKrvvaUzUIX
	zKtQpQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj701-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:46 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd972129so49283206d6.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635266; x=1798240066; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
        b=QlUi4fntNKRF8otFmGtIqxCrBixBAYYUKJyMgyyWCtXKyvir/XUcwJxIG/R851mI+J
         jFOBned30fnGe1Sde+fskM/EOZVwWyTcs2myfxvDsipeZQO+90qmvdq88BhxrCHqpmvZ
         U12bZmqA7eA6lZulKJlY4TqjhNNtJMals2ew8h8Okedn7mG3YByWWPlm2xCPrlVZE7Yx
         Xl5r3xhKHC4L8ym94TnJ6Gl80Sw7mKdFG2UMXo9y3ymV186tVDGdQZ9hk/VUoxtmRPki
         ONXtpIESbMOoEJ3bQ4Bgo/+Twy4Hn2xUDFZeKYibwmjyO+5FgOZfVDv6y33n3UnE/wwh
         U5yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635266; x=1798240066;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
        b=jCY+yIGZuINQsgYRMmn8J74wwTqL8da7JIj/tX+F6kLGw5x/CoOYH8ZR1EpiWtGQTe
         5gcSyje/HslHAw2Y4lnfxzADrFemaBT66o8Gt7AgQNMxvDxNSAqEQiqCQso39Czi2KMg
         tCsWt+AYCRhmRVxAPm3/GhxVHZctm8dOFgJlcl6qZjbumrgQaDuf0lRts4F29a3GHZhp
         MKvIEdaLUikg+EF8zcTUqf2r7N9VeSh7sN/K8IwDPFqEj1DzQ1DIya9kKPZEO8JUyJ3O
         5fxzRbaM3t8f+dejkGkhpad4MOLJ0lt7hVcV/h+/I2DpiRlxoHGE+oLfeZHiiT+eLkQi
         Be9A==
X-Forwarded-Encrypted: i=1; AL+hErGZWDlrV41xKK8y2+Rr7m3IQbvSW+bpmAnVCY7ocJc0fWS/1j0ZNgILC1O4aVFpZmwcvmva9gIZgtNi@vger.kernel.org
X-Gm-Message-State: AB4q+uEH851ayiaU0pf+f2ABdmQhwIZD3P+qK/KbPO5+HmM4y9Jpv5bY
	KopNzJmB4rcjKbnXBni6UGUqj2Tt0YLeGr5NCwntsqmq8nhm2du5mnEjr8f5ROaoSmtY/sDh9uu
	8S66XIAzr7C0Myku6qzC4rC+zBTGdtpmO0fUAoecYJ1Dtw1M8/v3aVtmJ3kyUEkAC
X-Gm-Gg: AZFdTZdhd3axlfJaB4ybtWa5Jicj5K7vxzF6YkGh7Igr8PzIbpejOXDRs1UYKTvTJ0G
	CNCCwx4SFHMFpqi8rJJqKhWZFfD3SMdJ74hHOyK8I+dKjxOyK1NT4aOu5nhqTUqMQnyl1WydvuU
	G1N7Dm16xLLJ21v5DbTAr07V8zvmckWnp5j+wuRVNK7jKDJxsDmuARwfbmcZRBBgn8zn8PkxLPQ
	YZtxEvHr47XxTIpy3t0zJth34H8aqcBjFEtFTIjWJYUVsCAX2LSHBLTrNrt/6rhfzY2jMCRpFp4
	YHnBurglODtqBByzwGWGjCFF3JBrw7l5CGm7/mkVM0dhlv6RP4F17JmXXYZM+fj5i0sKEyThCNG
	HrPpArmVej6Is+wQmt6qyF5+3pQrMiI5xXcbTT4nd1qHwe6QdYgy1gkHcxDfuaH8l0TmuzUgglx
	j2+JKFKf+K8ZmiqvzGnxXvp67mgHEwC+E0I4/taIHhpN693YrLTjrzkeEAqkwci7qVqZuLS2N4
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id d75a77b69052e-5606a51c6c0mr1019031cf.42.1797635265945;
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id d75a77b69052e-5606a51c6c0mr1018231cf.42.1797635265457;
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:24 +0200
Subject: [PATCH v16 40/70] pmdomain: qcom: cpr3-gfx: interpolate the
 MSM8996 open-loop voltages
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
Message-Id: <20261219-cpr3-gfx-v16-40-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHpuTdWUEWSvOTssEkaLAtYdDobOrYVB/S56gkGcxQk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw0L7ZhR1odl7oBXzgL9/qt+fvS1eEyzycz4
 jdfX34pOQeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NAAKCRCLPIo+Aiko
 1aXSB/0a69KMG+Ct9vOzh5dnlv+ZED/4zQhfCdHlv1CGUq6iReZki2iWjuSSbdWakOqHzyRdiZ6
 Qoee2ji7QqyjT78fD/v9IQDIz3CkJ+1Fg1Hyt4rzesYmewu2gduq/aLqiJlwFiWwLmVIU1uezWc
 k2YpM1Dh6F2frELp9Tz/3XvxbRB0j2nvXhtzPSlfOhRG9PrNEh8sq+3HcV6zuu98OKEEC+HxuSi
 BMSWfGTMlQ60h/qUE87ukBJPGrCd/VbjhNPAX7ZFvK7+oQKs9VjxJO1XmpcauKx1RAmqS+8v/qX
 l4PFIQmz4TQ71M9tZ5noba64ivDR33fEMX7QdGRLmfsrnnMv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bcc2 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=OPWHjpX3Lb4__j16PEoA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7u2tGcp4FPEb
 qD2uhXekPmFIg5M2zVHI0AIskucXFcdyp44b1XO+EfBkd3mQtN04G4KlxNw9SfFXCrui0lBPgUi
 0XQuYdJi+rk6WQ2uG1Snw4oEzYzCbgUdZTX8hQcOUYLEp5cFtF9UCAWPQSmIjD7sL0qV6B8G9SA
 HSlGLBblMTZ8J7mvRTrQbhIHeJhbKAaB6ItHC+Kb73PRyFgjYcDdQmRb3rVtxSjWg9YwwnLBupK
 XHkdITA+95D90hEh8N0rsn8WmQAr/bih2tlZxkTyMnNXw0eSo1JAQLE0s5VE5wjWpX5qdR8cQ7Z
 IhI47MNCkoRQUaSTAtSd3lfMBqXPDulycS4xXPyytYO5MtBOcvVG4DfcuI9FXlycPHb4930KvwG
 xy/RQa7rYVDBTN+OXtloP9AZs5HEgG6ppjHZRkbL4+fObi8xbk8wJQ9Fngxhxl1pSox3UfTkUkM
 WxhqBBzMP6GfYcUvXTw==
X-Proofpoint-ORIG-GUID: SAlcM2jdo_Tbkf3j_ZwTzp2g1wWMJuwk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5vWoALAobPoJ
 lRp/QsXKvchMTfj9nxUcJLJZN9n4uPjVUBa7Xo1mpKQXxCbSJP8setD2xG2n89+sqcCawLQx2fd
 YI25T/lFK2BvrW4NXJ9dPxzkU0f6rMU=
X-Proofpoint-GUID: SAlcM2jdo_Tbkf3j_ZwTzp2g1wWMJuwk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

MSM8996 and MSM8996Pro run every corner at the open-loop voltage of the
highest corner of its fuse corner, with the fuse corner limit as the
ceiling. The corners below the top of a fuse corner run too high: at
214 MHz the voltage may reach 745 mV, where the vendor kernel never
goes above 670 mV.

The vendor kernel interpolates the open-loop voltages between the fuse
corners on both, and caps each corner with its own ceiling, the same as
on MSM8998. Do the same, with the vendor ceilings.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index d0322ac87121..e45c3fed4984 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -928,6 +928,17 @@ static const int msm8996_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -70000,      0,      0,      0 },
 };
 
+/* One row per fusing revision group */
+static const int msm8996_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+};
+
+static const int msm8996pro_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000, 1065000,
+};
+
 static const int msm8996pro_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -85000, -15000, -15000, -40000 },
 };
@@ -1098,6 +1109,9 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
+	.num_corners = ARRAY_SIZE(msm8996_gfx_level_fuse_corner),
+	.ceiling = msm8996_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996_gfx_cl_desc,
 	.aging = {
 		.sensor = {
@@ -1202,6 +1216,9 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.num_corners = ARRAY_SIZE(msm8996pro_gfx_level_fuse_corner),
+	.ceiling = msm8996pro_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {

-- 
2.47.3

