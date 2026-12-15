Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343294;
	b=rz++JQTZrl9Whn64AE7/8zbUJUlklaqW6lCcWtF3IYc5k78alvrk9cckAl0SehR/4fxy
	 iZFhMqBxPpEpvt3d3CFaOc8AAhnLRXOwVQediILZnI5dWptBUYfdsm8iemVn2ZD4zW6to
	 udEJjlvWdMOf3bdJCslpCSX3fr0q1p9qywWu2ddwrewjStp3fHiHVuzrzItEoST4YKJk1
	 ksZsWbTzDpSSzqtC5bbODyZx+Sc8LeHD4pakKjQ+3Yb+vFU0efSfyuU/ChvGx57ULbtaw
	 SdcYLSl8s1ghiB2hmITyhWPTSuG6M3gTmCEVe/w/6Zuanf1O4eWqHISPq54tSDqH9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=;
	b=KRlQzRQtcIw/2wOyh1Qj6P/ibrhlIY4wLF78r/bneUvIOOoBzzl01dq1HFvzA71xOvJo
	 gHllOLUcOVbqOFhA7K7YQHcZ8jv0I+K8qZkAzQKUM4ruzo/ArQLJk+bEveyQzKNM6SRMJ
	 dzY3JQu0vgt/yEDgSrZ/r7L+8J96LEGO4Nn0NBRQisCI/7HQFBr3/qif/PrsassS0CHf7
	 FrZKL6mbiracCX5eL2im38QUYDJdrPvMqi/2ZH06z2Dnxh3nh9iwjsTNQCSDtbdJQLxWi
	 Ks9wBl+il7LUBoyt/DiT+iU5AhkictzSTLRRPNZ5UUeSLKnF0v+oKnakh4UT28WMR+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3fr08pv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LKEbXbc/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0EB606A68A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0EB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3fr08pv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKEbXbc/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2dqp2052271
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=; b=F3fr08pvBD9sESg9
	JoxD8LyecTExsSPDNK+EXzICR71C0x1OzutgjtDa3N2LNvZMkGlAi9V7yIxST6Bm
	y/KhcSntUzvAv3H1WVhLxLqhP0xL/cisrQ+cJZDaSfbHF0yueeXd+WPlGInb8mRy
	8SkxsWH9BnuFCBC/bdJKon9doPRveclbQafgD79TQz0TiXhKAbt2uK1PMxAY0zEC
	In0vV7mU9okr0+EQiljUMdMM6+4dFzqnszbvNBF9kslEF/EAMgnVAw7aA2JKinP5
	t9tAes8tgXKw2bCsQHs2OLAVe8c75B4GOESFgoiUx8AhizuYAgw5WgNLZNxGAOM6
	xiu47Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu329-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:33 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0493d1a16so264977e0c.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343292; x=1797948092; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=;
        b=LKEbXbc/ulI/czfdNDryImc5H9EauKsBJvHfR75RW7Kr77Mvn3OkAS/CuytebGTHmA
         /ITMUkN5uTMHu3I9VckUG8q3juVrP2+KElc7dZER7sxCkqezp3IgpFppV8KqcyykAtrC
         E1gE2cW/FF44zFC5R3+u4wMM53eXjz8LHvNUL492iEMnnVue9MEn3N7K4ct37k5w2n+C
         lSgD7Kr1T9N6Gm3xyKFfr7cFg24jlLCbkn8wXm3nu9gFHj5yIQyksuHpUf1KOnHLdoBV
         RKahED/PqWB0wGNRncECQ3ORKJdofHZoZlNegEJ4m2AnHNKzzQsGzLbVVfO0s9jYR3Cr
         Q/gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343292; x=1797948092;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=;
        b=tEiRGS20wBDYlCqzuoxceBIUADzBnRBkDGiaRyrjw58AL1wM5MfuGMROEruIFyH/YA
         NVBK0BziiiHJZlq8eyITWYPZQ85foyQpIbEWr4VlzNDpSc2uL7l7BXvfAlESyu2jGfVM
         7PuZ6y5F0FDNvjGzVQpMM9DmOShBh0Nr8tdX9kGSZGogI1OxwDFuobQyEMrRAQyJ/3OC
         Uo5Hf5M/7ePtbir34Micl38FhmtolT1RVIz9GtIwveKMqU2UU7NtlwSejqSl6DWRK7xB
         ZDqWnrBWLWoSPuOvALH+Xqu1puaM2K5tG4cI98+Hhtaf6H6sirQKsNNuyUE15rMWWpmW
         Am3w==
X-Forwarded-Encrypted: i=1; AL+hErHsdprNoUu/bOqHqYz7etBZnTnKljhiDiD8Mkggnk18B0PHSnV8yqkXK4YckLr+lUtbsVbTCuxEgJcO@vger.kernel.org
X-Gm-Message-State: AB4q+uFmNVuoG+Q+pcjVbgqybnP8pik/nlx4NdV5/36pmX2ho101+PGi
	l9rtS7Vsv/eIKftYLHw+WPXVcRwm5lOsdxn2wvk4gwTNPGeOm1L/LoUYb+hWS+j/1Ek1yjNZ5Jk
	OuKxY8xAKlfQhbHqNQyHeTqC14wdcsQojXlVfrxOLwZiJlg2N6OBim3L7jpoS2+3E
X-Gm-Gg: AZFdTZcCwIa4n4trHvQMSyIS6xXSu+BYzAQlqbV6hbTuGmqOdlnfMDOTE1Ll0Edo9eT
	OnQeDEnW9jcFUqctQ3c2y/UhEfGQWykV5tazKrL2zhnADJ+w721SOiDvN/jV65N8ABhcW2hnYMH
	NWfaspY4k7/wr9ktDEq5kPs838YAYEP0Sd17zFCG+M1eQxBp5/Sbx7efJz7Em9INIhLCIDQTPD3
	WO1S2s3ZB3WUJcOdyHqoSVxvtZkkiI880slXtjQQJfMVgl+Lq6mts+/tVJIWZw/zkPN9IRYFnnk
	niRKjvrG01GcMYLIT6V5iu8lqtiywLw4XCEw1RCJJhlzzpxEywlW35eGj+PkXjtse+VahIO+LRs
	84uvzSr3QYSkfANDw3OTQnPOwZuNvY8T6RoDOqbT1d7TAdS+PqEFfFzJvKbQbyDEA2NDjGjHxCf
	sxNZGeCVtnVwvOZXN5W4LcZuH5MOZCVB6sWQfJzJqWCQUyGd1cHeENqlMJPk/kz5US6BWLtR5s
X-Received: by 2002:a05:6102:159f:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7dbbeece8d2mr709208137.0.1797343291948;
        Tue, 15 Dec 2026 06:01:31 -0800 (PST)
X-Received: by 2002:a05:6102:159f:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7dbbeece8d2mr709060137.0.1797343291280;
        Tue, 15 Dec 2026 06:01:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:18 +0200
Subject: [PATCH 2/3] media: i2c: ov7251: expose the gain as analogue gain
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
Message-Id: <20261215-ov7251-fixes-v1-2-b7811cf701f2@oss.qualcomm.com>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1579;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lsnrExZK+ZpgQslXGcqC2q4P4h3BBTz5btYIug7Qsbk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIUg1Wd351tSpiR+kFcFwC86W9+YZ8HVcSCPvR
 25AB/JNLPOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFINQAKCRCLPIo+Aiko
 1VapB/9UVxAdiQDVxbbr3ytLueWqwPfk2E2VsSLJ2/XTklOQ6dj8y37m4iZkDaelSuWjXvvMf04
 9ocvw/3LMC+l3DlUJDoKqOgRlXFMXKboLuRMQkyNsfqmFNpfcKZnSKKLs5t05i0wHYkLQONflB7
 HSRLd5NVPCcKtSNapUeRwnQQcNhAV8bgXHKvThQwh/xMqj/dnOedsCk4yAUQldLaiLID6NC7xHD
 N7VHxHJnVmW+2R82+zv2RdzTQy84QxlqOqW1xpbUvbQOrr9i6cUWNE2/Iz6CvClJXRreWRF2qVX
 wO9GbfYUUyGbu+hegNS4jTNWoT6w21LZN2uXIZ+MUZHWbQp0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2wK2H8b5Bgco
 UlG8K9HAIyk7aQgL1HrnZQsSps3XJSLP89Qh7x19JWDIeol3+3YD6RL9Pp5mr5uKv6HoM/IO46m
 hdxlqeBS+sq2xVoOAAuoa+HbGQDcIMMs/5A2eBpfE6pGuoda/3rMhdiYuCQ41l0OHKolq//VHrs
 xOs3lvT9xTY+qqfr+iUMZpywyxsU06mnsHiw2VBv38JlJyK1ISsWxSTmtx7uUkNyecfQmsvVd5M
 iEgb5X6pvCdI+4bv79W8iqUk23qkLlBCoQy+UyzFYV6YNDZbl+8Ng/SA3obw7r+LLMykMzx+epE
 HRnwrn2gk+AXiWAN75F7/FI/S1oksNhMSUhfvJK6i8Z/TwTJJDUueoan6tzxZlFNxiLW+zKsdb5
 Jwc3p6paFuLR9vmeeCUaJK6BA5QLLb1ziCf7KV91Gm5z+asc5jy/lc50j/jCo9pqilmxEmPXzck
 m0siXXMT3rk6QzsFMfQ==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b21483d cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=i2K6kODkW6aWeYtX_TgA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: x8IdAsnkn1XcJC1_tdc0J-g3A-3N0QnA
X-Proofpoint-GUID: x8IdAsnkn1XcJC1_tdc0J-g3A-3N0QnA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7VpHsVJObFmF
 2DabPlYI7bZg51W/85ANuA/GPpmH9CV1NOQPB73M7N8mkw3YwrsmT6I7HAu2Jk/GQffUtQn3y2w
 Bm7zm/Xoz+DQba22TJi/MckWk7ik72U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

ov7251_set_gain() writes the AEC/AGC gain registers 0x350a/0x350b, the
sensor's analogue gain, but the driver exposes it as V4L2_CID_GAIN.
libcamera requires V4L2_CID_ANALOGUE_GAIN for raw sensors and refuses
the camera without it.

Switch the control to V4L2_CID_ANALOGUE_GAIN, as was done for imx290
and ov5640. Applications that set V4L2_CID_GAIN on this sensor will
have to use the new control.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/i2c/ov7251.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index f3264140c747..13f5bccc87ed 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -1052,7 +1052,7 @@ static int ov7251_s_ctrl(struct v4l2_ctrl *ctrl)
 	case V4L2_CID_EXPOSURE:
 		ret = ov7251_set_exposure(ov7251, ctrl->val);
 		break;
-	case V4L2_CID_GAIN:
+	case V4L2_CID_ANALOGUE_GAIN:
 		ret = ov7251_set_gain(ov7251, ctrl->val);
 		break;
 	case V4L2_CID_TEST_PATTERN:
@@ -1580,7 +1580,7 @@ static int ov7251_init_ctrls(struct ov7251 *ov7251)
 	ov7251->exposure = v4l2_ctrl_new_std(&ov7251->ctrls, &ov7251_ctrl_ops,
 					     V4L2_CID_EXPOSURE, 1, 32, 1, 32);
 	ov7251->gain = v4l2_ctrl_new_std(&ov7251->ctrls, &ov7251_ctrl_ops,
-					 V4L2_CID_GAIN, 16, 1023, 1, 16);
+					 V4L2_CID_ANALOGUE_GAIN, 16, 1023, 1, 16);
 	v4l2_ctrl_new_std_menu_items(&ov7251->ctrls, &ov7251_ctrl_ops,
 				     V4L2_CID_TEST_PATTERN,
 				     ARRAY_SIZE(ov7251_test_pattern_menu) - 1,

-- 
2.47.3

