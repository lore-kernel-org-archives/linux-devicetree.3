Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050100;
	b=U0lNUZ76qMOLJ0YavRau1waG/lgze+hK5SRGxCxcya3wKjo34SvPp0sexlKNqzIRdP9C
	 flmGhS8kpga0h6OVB6zJZeAcWilprcaODY0Dxcav1vMtI5UfRcpXpK7NJn0Z2NAtOa0Ue
	 UHUCVjZO6kzGt76hxFeSRs8t7QVXhQITekh5BvElF4yPey/CQdWRDOTHTal2B89Q3cxzc
	 9R08OERvnNsV9oxBco1cahCkttjpqRjwJ1IJKYLVGhcoP+eVfXYrOASpaMtO9sFvo0N6l
	 SP+619Dz7JMmfi3ohOxDTBv/fZdNjj/4hYXjKNlih2XrHfp1zJ0PDujYW3yHpu0hC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
	b=h+5CUxCpUZ/cLffLVLNG4euqBD0II4H/heMFTICEisrRk8PX3AlNEWVcufqstWAwwB99
	 iDqUU8FI1Hduz8AXoqvxeEbr9tNUP8vn8rTq/UZGgc8EXxwiRo5/sTta5cA1Lo2QFLVNj
	 NPZZDbgvHivZ5TWi8w0sLR3BZX/+ZR3NDzOxcmzpgXLNCySkd9Iy2frOh9D92lx6p8U4F
	 WIJS63VeEx9yQYGA3ssrUrdByQ6v2ju296Up8vJgiT0Eq/0/NRK+0CU4Y7l5YI9kv9ity
	 JY2fLPiOr2Bf4GTkMb1PqrZG+Yt5fFymrfvsrJ07pWBrgTf9fDFJGdWm7mAwTERWp7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D399606A6B7
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D399606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8K5w2205613
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=; b=cpREWKg5tan/iflj
	Khy1O9OAbhYJCwpd2KVLMgcA56RGEdZ7q41LS+SgUBIVUtmKIhdXQV0KqBp+iERk
	E4ceIcJyFi4YU/WihxkzQo+eUCZqAGgSi8Hls7BK41r5CmMIgLaGrwQos+sXkcWD
	BcRsC6OK55Q4Ej7ZxcHgB0BhlWjcNQghbhQPwL/e6N1k3enKs3iXh5SBEsAvpLrW
	VCmXsv6NQeJriBiwcbvuh1+QWbeX+pwQWctN527huYct8IfTyw/HWmRPDArJ1GS/
	jD7V+TWurHkAdq2GnBctuFxSXlPNP+Wjl0dgyMAyg+czCgVmAs3SR0Ms6JnF6Wtn
	e7Nr4Q==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsqq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b3b74c495dso156133257b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050098; x=1796654898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=S5KUTdw6EE0xvIeuANY1RbOhwSsRuFklMOqxG/hhS3aAlh6nq17EvdA64RIkU5pJj3
         fid5CyYFEBqXHDPV9M8foGxKe3kgAdULvrBEJavJEEZA+qrZY8qEOyPIfWYCbWFLNKOJ
         4HypA2ZbgjzxC5fSRB36+wnzWTFu7WMC4yH07oFCj+8eI7b0hAsBSKRt1aEAVCzn/fH/
         ESjEWG4ZtaybNoWKLcw4Msp+1QVrCFMSOSR6RT8/NjKuctDk4OzlExZ/og+Ze4inycyA
         nkiICUfDZH4vzXkZ29siOJuHSSVgAEF5z+GMPBJJrB73aD44WzSBajoxwNDvSMACHRS/
         195Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050098; x=1796654898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=AWt8fKvwhXaZX2XJYO5Ggzu2r7vhh02hSWFnAIrLCIIMmfiQ4e9Fz1LnI6v+zKUEL5
         1yZouUJu4fa4R44s35PUae1n9DV3Mj7MtDfozx+mzMhoZAD/LzUqJNrvig54djLb59ok
         KWUBmcROEegnwK90u3xvzbhMqLjhAxRHydM+NnBYLURXJl+epDPz/djAvAdT/sfbxlE8
         yL1YVcM2grETRLcwILKkYkXP39U/oS28HoutVK9towe1ynvNdyogHhpRybKqzfW1x3ft
         H333MOKsPX0pQ5Cf0h4RpXfZPu5ZRadFaWrAScBSa6PGdufNKBoXEyv05Sj+o3NOg241
         pzMQ==
X-Forwarded-Encrypted: i=1; AL+hErGvUCxwj4RRODUCFV2qMVBKBprw32YRxuL2E1d84VNa02iiNqHBhZpNsy18qQIviwvK+/6WdN6SORzk@vger.kernel.org
X-Gm-Message-State: APuU4Z9vciY59ZOPqqvpO4Eo2t5klgtCfU48JkiGmn2ujqsxqVxXrbwn
	eUtVaLJSC8cFZPN34TNofyX2cxRmxz60DeNgzFFZD3xMluYpaV+Yg94ukO1rrSU7Q7Okr/OMO3R
	yBjhVDmwZnZEg6tmu6kEtOEvVFp0hrSDOEEIzvUGwnfMqVYpaqZxfrqihwWq2K/ld
X-Gm-Gg: AZFdTZfyGGHvPsJ6/p5xVq2Ritl1XUBoGYo46SWiJoaqbzNLwBMPiI79WzWcSAtwIGS
	j7oBdlJXdf4hWM3ps+ePIPaJduaLrIOKV4EMVrfZNY3zITK81mVUtsRnXC9p/HeXyFhJ4GpWQ2V
	+tHQR8VdPL+t4sgWBurLqGGLMeCOSw1fGTb2yqXJHL1YVK/o0rIuly3G6cXomnrJJ8qfRNzYRG/
	VRXU2bzLTr4yUx2YF6eop69tNLGHdrTMkKYJwVBcbW3i7vKJOJKSj+kJljugsu6whPuzwi4kdji
	sxRc6wjILyW8PlOvVAdgrn+R3S3x+5BMGEB8DvJXm6p+BJpj7oe51YtJLTgUsahE9sAU6trRPQN
	IAlghf5TMyI3Fr9wnerk9s9CJ1BFez3z22qbgCzZxr3RnWyowQDx1TFgr2ZCIS9dxETKytfdmM5
	Cyqq3Econy44p5+GBSgt2MepUjHik7YuK9PwxPIZvSbNrVjiemRRNOMBdw5Y63kHE=
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402287b3.21.1796050098340;
        Mon, 30 Nov 2026 06:48:18 -0800 (PST)
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402037b3.21.1796050097972;
        Mon, 30 Nov 2026 06:48:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:58 +0100
Subject: [PATCH v5 09/10] gpio: shared: remove unused field from struct
 gpio_shared_entry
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
Message-Id: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gyj/ChOHQ3GV+pAQrZI7Aj+LCmcubDcyu6k27uxVWmY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYycxyv0Oq3poF6m+6PIq6Y6wiOK7SxaAjn8n
 4s8Z6UkUn2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MnAAKCRAFnS7L/zaE
 wwljD/0eA40NfMyBTEb+UbjJWZpkVp/g7NFGdb1FU66u175qd9xZqxSe10m9+58LFBDEWwilG8k
 1YLqreq3dtT/UJ2ngQT4xeM8PT6hXJeAtU95ABXHuQIKuss0LfXB4vulVrW+qq2yEWw/KDwnU4k
 ryciNl0M3CH0a3hyeZF24sBVo81KVpe00QQL2DYg45M/zT9oGkp/hI1V45W1MQV257ozXUbcezi
 qoGIxGPCLstSoGPgfuoW/1Qrvkd7KuVbWBx5VRuFsgxAnpwGJNyqDcqooYM7QqmNeG5E3108fr6
 Eq/N9MxdMtimebSb/zfODeiIPnLCtWzGQSLi75Dq58czfa+ki1dq6QfuuWEExDy58KTKwEqlVBH
 0PXEiPyzI1eHGT3uP05qS/iB3Sbie/+q5gwP7G9llgUYDnyz3FkjwIEC5fjp+7TpmxNLYtoXWwU
 5kOePEzlIhOLFtCQ9ZeAI9lUu3fufE/yE/Jd4Ca2xKoo6iFS0Gay87/fRWhYKFcWVCuyrXL2ofQ
 +yHFNn+3BzHis/G1c0AVj7mrTRnX5ThSJGfb0HutiI2JZeHKB3KZu6OREID5ugiDbGy4Dp08MDu
 RTQnFtIoHTe/9tDP3unDFiazKOEo1wZFxF2crrfBpxXlG0rVft+T17pALxtmlNPdOTA2uUvOODf
 DnTcxncRnPxs1Nw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX/VuRinsYNjnY
 jeuz6BduLH1yrPN/DZtGnQGgdhW0tGx4BwFZyEmTYKRVLrH1vpVlyjXuEcPc1l8qiqZkJya0Tbg
 XbQD/xtTXYjNgswanypNIiDRKZS5hQE=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d8cb3 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=AZKRSRgWbs_cT9JdyuIA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: KqAbipE1kieVngOUBGPn7xQLqM1yxqSB
X-Proofpoint-GUID: KqAbipE1kieVngOUBGPn7xQLqM1yxqSB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX4KvP2shTKMsP
 hpJ30ue7IKcDqMSbVk9zOecY+YV9ULpinJyGfnwmCSbksTu27WiADQvjXQHzZsU+AeGPHgwl6+A
 VKKJvSnVQvvYbik6Z+P/9mHveH8ZJ8EXcHEu0gsY0gk9BHI857zWWBKnYVXEZ8VgHl6v6E6LGOs
 p1D0wEDAL7hNFRqCCgwF0CsWzqZj5pfrldqNIUfqJ1fq97961F1g3UCgI99nqx8lYrxjJiTbFSN
 x1DNVGcJGxgxlNc6mC0XpCsIWZtQ/X/98NR2dQAryky6b/o+HBJfwTSrmLDa6Gxjgy0AmOqpsmN
 4m6TDd/hgN7Sv6HHsTVy97ynGbLlpshSRZZZ6H3wK+c5Ly4L3NL43JlWu4K4ZTvDd9IB8qY+Zf3
 Xszy836fvOPWtjv6OlkaeQcz/3HNjGaIMNmhPgyFTC1aGLOl3EpeZuKuyuUfpsYD/hSW9enmIPM
 c0ec84xxh/AmFDwhZXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

The index field in struct gpio_shared_entry is an unused leftover.
Remove it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib-shared.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9ecdff8cb8e34bdd546f44a21d9ed9..610d4b35d37c512eba6e8feab58dca2d9da0a152 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -50,8 +50,6 @@ struct gpio_shared_entry {
 	struct fwnode_handle *fwnode;
 	/* Hardware offset of the GPIO within its chip. */
 	unsigned int offset;
-	/* Index in the property value array. */
-	size_t index;
 	/* Synchronizes the modification of shared_desc and offset. */
 	struct mutex lock;
 	struct gpio_shared_desc *shared_desc;
@@ -228,7 +226,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 
 				entry->fwnode = fwnode_handle_get(fwnode);
 				entry->offset = offset;
-				entry->index = count;
 				INIT_LIST_HEAD(&entry->refs);
 				mutex_init(&entry->lock);
 

-- 
2.47.3

