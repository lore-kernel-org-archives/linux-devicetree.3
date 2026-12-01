Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145836;
	b=T7D5Xz9lmU5PowvtcqAlHGU1n1nNBae4e0s9InFnwdTpaySv/PWngmhwySyMUFJfD0HP
	 S1sJFWCiTB2/heT3JTXELc761douTJMnDiqrGBWrIkjO/kaCmgm5lSsUHcyamuhV1jFzn
	 APpZmpitnKut6LboIBMnJtL79/qEvYcEBgfvdnLo+aalPH0Xz6jE9RuwKnUGcZhxjhJ89
	 kUnSvSAnWcKt/nhlDJ7wcG8WjcWF0rA0bJEDuJhXbrPBn/875GHa1OiLZchz8E6pTS1fe
	 24L0+T/ji2RN66tXrqdw+jJYri5pUbxuZzasM8w17zsL+d2XcMVcgV2TpaZGtC5ZyZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
	b=GQzcpLi8XaJGlaGRBdYUYMzDO8OiOB9I55j0iw98FsHwqGWEdVPLCs1TsQTcfsKVlgmC
	 6jYek3+gw+apZXRaE4y4Kv50TkROTV0G/8dsp/IPk5UQERKBkJ6pkHDeOeB7eAcTksKQJ
	 LTNzXxJk9d2K2jOFcq/u31GpVGhe3aMXZBQKxNUacFrPyOhO/sg6Y5gK9DW0HkQQkcAoo
	 fpIEfwept+q1ms/2Dm8FVhcyso4fjSl+od1kmbgZU7bB/Yudm2d3xMXadZCMWmO2Wj4iw
	 UDBjmRGGi7mn7aaTWPEhHGMgDDd/kqSUWHL7ORR3N/ADmIBMB8tsNK85xQFfU9ess0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VqUH7zXY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YggRpeKn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F962606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F962606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VqUH7zXY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YggRpeKn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ibJ085422
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:23:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=; b=VqUH7zXYoc9MBBvq
	O3RWA4gzw5gdrXEHMKU4gQ1efQYyLH5BsBM8uYrPTnZZwLvtoRqfRu2aShctlNu1
	/6SbtcE24ECpqrh9tEmGvcFCAyquO3r6lDMxeUDmY7TgkSXSOdmE74Ln7tJ7tiLi
	YW3/4x35HNHPOz4oX4QRTOhWNSrXMPBNNXs845/MvIXsGq56UPGwdYhrRMHiaNIv
	ZJAlaxsVTD3jIoBrmH+3DYT5tW9b0+LvGvm1ZJ0w5Sb0+qaX/Az5H5n/VrtRoiHF
	fsUKwXxmHUR2/f+tG1zsPN5p42b064VWXzTe4s5uTQy6Shu6gXdXYQYzKZ+nKefI
	O6oZAg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79nmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:23:55 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13992003eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145834; x=1796750634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
        b=YggRpeKnauVH5TH21P7ae86dnUSozhrdrQHumodJC1H1h0PdhBlPTHDymD9lLaIIOW
         p1rJlt/v4cB2ROieI30xnKNus2LQ44M53s1G4cTgia4OW65rWrVwPwQ7CuJfV7ig/kbS
         WnlRKmMdFHF4BIPun2i2TvwcG0fwaFPh4sdSxSzrIzacaIXmylTce+F3V12B/Vwhj/NB
         IW+eGv2jh5zEhLJgpo4/ENYooI3fkUK0tqj3uQay/xx/yUP6OssWuNfKKQBdwlf3oUTQ
         +55gpLPyfar8saM3+NPTfpuy2A1LDR5ioiWNdcH8AU04SLmEbWN143jAsyUAm+lxKQku
         9rzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145834; x=1796750634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
        b=K+BEbkUhrTNZsAYQJpxDm8vKunFzw0VFMn7SUZrmEFeJpbk+e7vqnWTSs4ZTyYgYkX
         uEmeRHhX3NgjPrVkUYEXQkZB4guMKjdcMv7hYY8XnC7qvvlzNfQP4plimgSBcxAdZLO/
         2AIStNJDG0UZDJxGrUD4+AoYmRnXR0z17kXVGMjIux9qKtufM/+r8DM7w/E25SA7rTSa
         FjTqCQ9Xyha0JsYGihTIN5kqtJac/QdSwqaPnBKBRzZT9ygkSe7UZEKPwRiqC0h/zQff
         EVvBxfGS7gvfwqQ3HjADuvNHrcPo0x5eflD0YD75pvfXeJGLmh85hCKQxS2yairs0M3b
         QGZw==
X-Forwarded-Encrypted: i=1; AL+hErG9XfPcs/Vx/+3zXjJT9oRJUyyoeRsXdL0UjEVqZM0IHDSN39ku8cFRUAH4UaH95NU8WoBfaE1XV+nO@vger.kernel.org
X-Gm-Message-State: APuU4Z+EH06q8mpdxodMU/GhW+9Tbk1dUP0kKCSBo+eIxfJr0umugYdn
	f8z93GQcu6usFtfYpKKlmPSoo46YXNhftKOxD50inYPXn0KZwxpC7wR1ALl/ho3jBntVDhDvtsS
	YHuuDBUOUvlm39MPn7FHhiCI5rrMqwsGFayrtkeOZ/BpGUTqdgKPxCapb3X4VSTUu
X-Gm-Gg: AZFdTZd0IYXkeitILPCSMRPeEy/86R4Sg3QMkQyR0ozjeUIasNAJ6wvkFI5voJCMEJi
	GDXvFZ6NOo4UwkINRjWgIUJAU3fQ24V6J6qfMZBj6mP4YqgepPsOfi5woqAe7KXTAs0ZorBPY9f
	6jYEHbJv9py4NriGrAqrDOTEX3JPiRU971YM8PLAJoP5Q00AVh3cZieKma9wfRogsSPam/oN0Bs
	MAkw3pTppucfQ69v9ALrPDyAZWrOOTEo0zGbfpEA4/knmnT+pIERIANW5l8HGmfPvNkNfU4EF6h
	JLsajxC6EOjY4PyuGQf45db3k0DLHjlcndog/In3PU5w6pNY9U+r9LuU6HJl4vmp1ucBunYt8+U
	orj8l1wN2+ovgMY+IF5mxoEx1fYnwoHVaGteQH73QrO+S3WXpEDytQYHdWCDDhdPwsqk+ZL7+CA
	==
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36400053eec.11.1796145834013;
        Tue, 01 Dec 2026 09:23:54 -0800 (PST)
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36400015eec.11.1796145833483;
        Tue, 01 Dec 2026 09:23:53 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:53 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:23 +0530
Subject: [PATCH 3/8] dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-3-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX737gmoRyjFsP
 0AhnyqAZ1EZhMFvQsh2pHwjoQpByvYiid+eOPYJvvDq31Stp1Fs9QtYFEY+Yuqsyy/R/Jj8e584
 YSnWayp+k+qYlX4JvelxfuK7GctXd3uOLu4UCOZvHlIoDwRpPByyDN/HovDoKqlbbtdTtKlpOGs
 O8Zs1XS4hbscMQXrEJYsnZCFzeWBO0qtSSboJNKdZPmgYfhUjJoTD3msYBnEr3Vb2vJxNvpk4dr
 vJddmovqLLgkPYXjeXLyPT/RtHarDj2qsU4eZ5sjtQny5zVhMFpHfWWVmMiwlH7FeiK85CzJwgF
 iD9V9gBF2+9zDoBjI8P0x+oT/eomm9rmTiKy/GYpurqcf+IWMWFAuX/t3pSk1y1xwgB/mmsTR9E
 MFhbmzk7QUIP2TiA2WQXY6sCpLE4znZ0HLPebhEJ8Vd2Jn4UrMpmS+EPFzB47rTBzii90ZcLmua
 T4eGqgA6OlHzTfPM50g==
X-Proofpoint-ORIG-GUID: 5gnN4d7DARpoU-69bGmFCOEUHcVjrj27
X-Proofpoint-GUID: 5gnN4d7DARpoU-69bGmFCOEUHcVjrj27
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/GPuLc9HP/oB
 X2xCDyOLeZUgZ8EC8tR4Zh3XITPTBqUhRpHdJjbAe7qTyjf0Y9x9sbHryM4TRJZONMUibp/zUEB
 L6K01tnTZMqVvCJ34PlYyYcQ5JbCrYU=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f02ab cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pFW6rixb015vM6Qlmr8A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
Hawi SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
index 2b1354e212e5b0f72b756129372654c309a3f947..2afe4e30b68ae730dbafa22a59bdc5c9a92044ec 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
@@ -70,7 +70,7 @@ $defs:
                 audio_ref_clk, cam_mclk, cci_async_in, cci_i2c0, cci_i2c1,
                 cci_i2c2, cci_i2c3, cci_i2c4, cci_i2c5, cci_timer, coex_espmi,
                 coex_uart1_rx, coex_uart1_tx, dbg_out_clk, ddr_bist, ddr_pxi,
-                dp_hot, egpio, gcc_gp, gnss_adc, host_rst, i2chub0_se0,
+                dp_hot, egpio, gcc_gp, gnss_adc, gp_mn, host_rst, i2chub0_se0,
                 i2chub0_se1, i2chub0_se2, i2chub0_se3, i2chub0_se4, i2s0, i2s1,
                 ibi_i3c, jitter_bist, mdp_esync0, mdp_esync1, mdp_esync2,
                 mdp_vsync, mdp_vsync_e, mdp_vsync_p, mdp_vsync0_out,

-- 
2.34.1

