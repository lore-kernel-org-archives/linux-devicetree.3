Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263028;
	b=W9vcG/O8L/3RpJesiEvP8HaFLSJ4Oj20H509y+yT0W8YsqM2BsWrbE9kcU2lKJ5JUfqz
	 3pOz5IdxWBq/tfY2DEuX7h4mS28pk4LojtQ2DXkd0fnaIvGA1Otdah5fI3/s8YV/sYkAa
	 83L9aUJADlEpq99hIuedw+sIT/XsADXldQB8MKmfdcqah98MZwB+iWUNOmsEIOwaubPUu
	 k3fdCgYcKNvkOyDK1I/yv9avr3EB/1brd2T9WxDdoSbP21JkWy6eP9KbMGN1vMXkWassn
	 2lzazkyrVi1hbIuLg8Y4qswuTuZkATtPHcROfWpL8QcTqTiWhABDqksazbS5iYAwxxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
	b=c0U3MaaQ1aEXLjj8Istay950vDY5yQMCidZqclc63O6uc9dec1tGY7Uu2B52FIbqraE3
	 3QhTqUihT93pFx55nw8ZQqA5IvE9BIltDTf5GIx8Mm6nYTNjN5syCENOqfYbp6WrSoMtr
	 Npbhus5hpC1QM28+f6Sva3RwfFlDHrvZSSbTm85AgmVrU0ztmVKKSE8f/YMgvODq9YhgY
	 BC1MR1aWPMjbHgOgCIbyazc3IfWTxdo2o8G+MDGUmNg4JvKZhQs9SMf/Oo1wootCOORRv
	 TRiQuKDt5ZuEJMhBtCsrA/DCQb26DxQqOqm7xvp6cbF22TVUb1YU4dQCB97pICj/6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpFHZV6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jtt4gWsz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36723606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36723606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpFHZV6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jtt4gWsz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxj22297550
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=; b=bpFHZV6sVTCBbxzl
	T1BBmKA4Yvh1GSXcQhqd7vJyJBmOdemqRc44NnXsPKmT7+H/pe8P2ZNhLd2PbIy2
	Md8dLi5GvK4PlD3aIuZ2vVJ4gQu5oSq/p6aUXKSlEALPLjbtCHInyyMedi6+VFSO
	qHrTggpxAYYBP0rCcGIFxe12yzNqbHT7Rx3RwzIKXHhleTwYWroadYjYqju2AumA
	1qfutiCaoS05fKsDxApZvj1jtR7l4ZISMr58TP8RxEaexaeS51Bpw0u+484BVJxb
	l9Thcsf02cYXnsJGkvpqTSnKenzfUyqt5sed9pUy6ntj6Fl48UtHlKkXq8F7Ihf9
	f2doaQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9gj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso641007137.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263026; x=1797867826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
        b=Jtt4gWsz9bs7XvQQf/o0OGZnM7jV3HO0i/DaFpMSh2kXYDU66HfYhvIlP67AM7+sI3
         Bt6f48bkxT6MLaI9mPZ9qKeEUz2cDgu58DfMTcpEvReCl2Gzy6imLb0Wp5oFAKGAGAWr
         O1Xs+ipGfk1XKvyKkLmqz6hfQaVbvamQ+fFMbG/Cqa7oz9AmSCWjWG4bBZibNT48L23Y
         3moQIT1s+swnb/yoitZO9eOmrAVgtbOgYzyMRk2lZl970D84IMpnTINguj25iCY/aSuR
         sv7fEAgZWV8OJkxKzG19h9QXBg3V3UMpHEbt/w2YeJQB5QZbkyCLkhXFy7YoyDhjwn+T
         QnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263026; x=1797867826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
        b=GO7ORysQr8z2D0rOsbVaX9K6YFhnTJT5OunOIYl+c+VtR1zwYnY3b+uuMa6Kv2ltyB
         RLqeLguCVYQwpNpbdL7nFzMQ3cvd6V/vppTEjY9IFDL0r1CxjPNfKSeIM9scKQlsWVOf
         cPkeXTVlOT7YwXyADnVKQ15A3sSQKbzTRQLm66yX6z2ZmZ1Os0q8tqu4PF8zRdo4NEqF
         2vVEcRm6YE/8DysKqqTb5LalgZc4Ww9CgRf7859LugDU8tBtCjWK/ZcQut4jLFzwk7h5
         lAshuImQWgE83VkQDahJmg7PL5ys/C7JS47EsdsCewEYznfqQS4GaZKTQ+nBDHw2hwCV
         VuCQ==
X-Forwarded-Encrypted: i=1; AL+hErFukJwxBds0p75JEahIxC0zyyqv3LrDJfGR5II3Dwf/hCC4CUY8bOSVQisT/vxASd7d+krRwesoA7Ve@vger.kernel.org
X-Gm-Message-State: AB4q+uFUG+MclS0qo3X0/zmMSb/lX1aHEWkX7wpX8XMsCZxdDpDeYvDR
	dETP0BiH/168JP1D9K/4rkQs+5A7vquISWnWUV38iQWpXmgYkn9o1/MoGGpJzNAiWbJcYhKc7aI
	/nLtdxMBYvq8usmhPqvwf/Dn0Rfrnil7KKjDGcxR6o8JhpoM8BhxpmANiOwJKzgYs
X-Gm-Gg: AZFdTZc4fy3qDvoA2D3ijaiUF/j8ciDrGPuR8tV+vZ8tBMM+XyTcu147zvICFCJR8L/
	578T9WxfwikEruF84TbGrOTHL0+JahYOyJWt9gTL5L/OTjaa1iHhOAEETiZRDJix2cSDowntNDq
	7f8DoZXiBqKwxqAcpRYncbthXvnBJvPJFGBb8yNzT1vF+bfHHV2zc+qhpbURISwHssL0L8K7woI
	vmltNqn0kUPAUv9YLVLA18e919C/9HQYUo880WjLvnhPcvvPlf/m0e9cPWGetCRR4QN5xQCJa6r
	yHXP6tbFYavVF301c7x7L1ZAo+1YzHTsinOIXvRjzz9rEYMZc/F99doirlZDtDJa96jWusdDkDh
	ut7ogKduQi1Lj35oiXVzec4WoOEDh6JIVBppZ4nAlfifXAbIji0qY4PcpgpQD9GwG3ZMZJJhEaW
	fqBmfLREsSDH6KUaVz1nYSMiccdw+yZQ99JWeZX6tjjf/a8WVNsB1w8tfbsWaFvswIx5jpFj9bi
	w==
X-Received: by 2002:a05:6102:cd1:b0:7db:1828:d62d with SMTP id ada2fe7eead31-7db88c9e9ffmr3284767137.9.1797263026403;
        Mon, 14 Dec 2026 07:43:46 -0800 (PST)
X-Received: by 2002:a05:6102:cd1:b0:7db:1828:d62d with SMTP id ada2fe7eead31-7db88c9e9ffmr3284755137.9.1797263025836;
        Mon, 14 Dec 2026 07:43:45 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:43:39 +0100
Subject: [PATCH 1/2] dt-bindings: usb: cypress,cypd4226: document the
 cypd6239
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
Message-Id: <20261214-seca-usb-v1-1-f96855d06256@oss.qualcomm.com>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1893;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=0AAwt4xMkEqWOrlVRAcM+7ncPbWGMmzXWBRtmmFEiUQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tgMukLbuVyUZKd7eSKqKMbAC8qTgr6eTk3
 efJHaTTiN6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 wyFcEACnLzuEbgK2Fk3mp+6U1oNtdHNQoDYv/bw9HHypTuR1if/h4gU8lsMZZNZVOi8BDco1YfC
 WbycQ4+pR86EKsRZuTL9cPwWCDCMgfZqM3xU/haFFiO3CZ5BgEccG7DyrCu8V1G66jtqOt1Xtny
 DcIBepZAa+lx99kXVZnboBa1gNIVEGL3A3iuGMcAuR+cid/TuguUK9HzP0kmAywsy1Yu2uSFNAy
 lXLLNoJH5sN/3ttoDBTWn0qMJccm9v7tlgkouETL4AlKTwYvH1u/I4z8UsYFp8zxXJJ8Fopezvc
 jT1YwjDjYsBskt0jl2NLG+W8TofkTX4trwSsnFqTOMPETmpcw6SYzJKm3CK3oEOVkFuzppLaCKP
 hgvTL+OyyU4iE1uATCekOqAmTz/LUG4LwBfwSHyqvGybpMnQgtR0uB6kLrge/0WbkcZCbJfxY8G
 a7MM90TU2yRdbcL75/Gpacorw56haxigl6VP+zNA4qtLUTprNiqjYoUQT/Uv0NToYNOoCiP176F
 Xzi4dWQHCCOm87qtGYwP3Dyq30H+vm+6ZYRF8ji6V11Yuis7A7xujV0xr8OkXXQjxRupQdJ/gFK
 uCFqlRLBHxZHOn/0zjKB4jjZQcrsoh0gKtPdeQXXobyseuABN3lcE71gd892zkQKdkmmAmMpCdY
 Me4gFHc7qJ/rDTg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXzdB/lyivChCx
 SntlERZX1A52njiRFc/Ac0W75pIw5yFawNn+Ar5IIAiK6LoXh9WSAXFyMB5ImarfHJK5kJZlnex
 jkNSRWbw2xAdrFXGZ2XazWxUj1kwpdK53tLhzxk/5YHtEZIiBJv7CJDY9f5GwH4y/HlcjLphBYt
 rLwewx8DUkNb+DkjC7H1n4p2+jF/B3ixls+dn0HRK2JscRlGRtGlLwGLPx5sqMG+O95QK2UYb4E
 wQJ0zK/uVILyryTGham06WChFe5FxtfK/Ni4p/RvbHSMTY2RkhKHdeGSM2Izy9S/ApZ4I41u2kS
 aVE1in9RBzKTgTvxsnDXqiLCgJDyVqH6yG7uPJ1zJVipI8xzFUj8QTfM9UZ3uLCQNA3UXGmkP+J
 wxnwXONGc15kM6l66atff0gpORJHOVHJVJBmeGx63uIgRql4DbRx3c4J9PPsaCAZGUU+dRLdoBK
 /rwTzxTVVxi8jIg8yhw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b200eb3 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=Ikd4Dj_1AAAA:8 a=Z_-nxPJ8pOV4sKx3yhUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: ItYUFtuSzw4f5DCncpJfgGX8UfiJ7t5E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX3gKzC2J5a2zf
 9bHCIFwnn4zWhcUdlZCx3vkGx19JR9+Xg27GTbP2cEUnYivc+NjIZYqiZB6k9082kQ//11KnM0F
 voYvx63gFd9Kw/e9S8ZAIX3mKYepK/M=
X-Proofpoint-GUID: ItYUFtuSzw4f5DCncpJfgGX8UfiJ7t5E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

The CYPD6239 is a dual-port EZ-PD CCG6_CFP Type-C PD controller found on
the Seca Ride board. It shares its host interface with the cypd6129 but
s not documented.

Add it with the cypd6129 fallback, like the cypd6229.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
index d923ef82ecfaaee8e8a81ec756a06f61b8e7cf64..4e6b9ac32864a49feed193e199a6ca1a20c78e58 100644
--- a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
+++ b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
@@ -4,16 +4,16 @@
 $id: http://devicetree.org/schemas/usb/cypress,cypd4226.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Cypress cypd4226/cypd6129/cypd6229 Type-C Controller
+title: Cypress cypd4226/cypd6129/cypd6229/cypd6239 Type-C Controller
 
 maintainers:
   - Wayne Chang <waynec@nvidia.com>
   - Akash Kumar <akash.kumar@oss.qualcomm.com>
 
 description:
-  The Cypress cypd4226 is a dual Type-C controller, and the cypd6129 and
-  cypd6229 are dual Type-C PD controllers. All are controlled via an I2C
-  interface.
+  The Cypress cypd4226 is a dual Type-C controller, and the cypd6129,
+  cypd6229 and cypd6239 are Type-C PD controllers. All are controlled via an
+  I2C interface.
 
 properties:
   compatible:
@@ -21,7 +21,9 @@ properties:
       - const: cypress,cypd4226
       - const: cypress,cypd6129
       - items:
-          - const: cypress,cypd6229
+          - enum:
+              - cypress,cypd6229
+              - cypress,cypd6239
           - const: cypress,cypd6129
 
   '#address-cells':

-- 
2.47.3

