Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522773;
	b=upHZXHFKR5318gNlhKaAUcTjhXp4kxdQFCoVm73TNCCcUW4CkLriJrpLk2LhjiFCl1Ng
	 ZoyX/ExUMdISooekXr6qFVq888tQw0L7w+4RrWCC22f83WG4UzInB1M0YeXSLhZ8ko23a
	 AJNeaRgpwn3PaVVPew6++1AAJIl6j9kLofYbyjfJ+jl5/der9zt08w4Jl6dK7mibUzU5y
	 cdbqX4Fp85gCYkj6algXlCyVjA3koxfDBxAYwdPdc9Y9Rj9Jwj3SaSZkXGERgBcX9mFcF
	 9v8Q/gfpEstGkOiksMO+zg8hxB3PAPEuHcTjpSJg7p+Y61TFGh8GSFKbBciNIoU9RBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
	b=G/d3WbX/8wHTPb3QBE4RhrUpYkcahnWbXFt3a2EJ7fV8gkcJPXN50el3dg8CE6pcQAu4
	 SJTxdJaNdb6XNjHv0Fx7TlAqz/Qq8RYw0S7FfeUdYXegh5s9nfn1230TXjDHaph2xbsRj
	 50kzbUnw71cZqPMt68AKUf/H3sLEAG09y7iygOaoz2+F4XjmS5mGZ/QUJiA4Dk1OEMwGh
	 R0i9kx1ba6is93Ni402rum8yaVAblkzKvSZacqo2ipwvhx43rTYQw2/jys3qJe4wu7WS+
	 zXxTSgLNQotosj5aIV62aKTQzzszdu2wP7T67bHbTl7qusNSITtIKaFSuAC7Xlae0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGEqLqpK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3F0606A695
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3F0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWkvXgvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGEqLqpK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFceFs4027897
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=; b=XWkvXgvSEJyKi/IR
	06huEvPlr2RfoUBFlomGr3nto76d/+K42VDAqXVCDCaP153BbFA75RBawxftjWoF
	RYRVby4LA1eJwrKZ+HimBTjS8o2yFVw5jvJrSCf3AodvB9Hn+yNzvhN0+o8jK/1A
	iSu7quO3ZuzpZAtSyVs9n3NqCxKuFfhTvn/YgLfT+/KK78h4B944DZs5IHo4h9hQ
	EV/IfJpiN88YiDXnmPDsudBUjkhlDgaVUXSxq0E3NdTm4ypyqXls6GND7q8miaQT
	q0xnOp5OU9t6IBiCRHHPEQ5/ENinOYIiT59P6CZWyijFi1hVb4LYAezjwm/5uc+e
	1Cvd3w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjvq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:52:52 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d5f2a49so616787e0c.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522771; x=1798127571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=PGEqLqpKobfb8ksIC44iRTvMuUoqabNQo86EoGIWPQFqG6PGXgyYKFls0u3vq00IGQ
         sHbiS/qKSrdT1LgKFmGjhT68rt+9FMQoy5kY1ufolS5SglhvvY9sgsDrRUX3dXVgFC3A
         4hONJpnf8RNQX5UP6SOt/UrpfW7OJ3Y+RsYICTABnKBpw1AgtH6Y8zFw3NZUcZGFc8iy
         HTyctRsskiXmKnXeS+BV4kaibFOMnm83369Q9BHB7u9KMylfISpIHfpcjpga+mCkdHKf
         wphaR903v2VOZ3e9hj+atBrmFx2Odk22RlZeoPlHspjdCMSVGZJl0Tg5FyGRp2QSlmlX
         waQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522771; x=1798127571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaPrrZfEJKeFD4I7cliQs4OhuvvY3XS8Ix1Pu3KqWkE=;
        b=EIYHybdYWBa0ypkY4J64qp0CFj90n2doJHoSinHEzv8QJkZm2y5XNThzo3VjPftc1b
         cr9AEVy+SjGILWmzxi1KriDC1kRYTa+JWa4m9uCzxLk2gArruVNuOEVBZ+jGxKRwXZAo
         jvuiN2BqFbK3SlQBtKF8x7sfy8G77eEmru9ILGabQCs1w64CG5/5wSUZeB5PoiPFWSVx
         1nI7hRmZ84yjOV3zWDrFTptgcgPiQ/eNmhRHmj6RJa1rIzOfs+pg18CxaA/wTaZrHs0s
         jTOpCFk3FsfMlK8TBS9QQgDb4U80FW5ENAAuAA/Xlpyb/qGL/YbRPl+zZdxmBvELppQh
         OJIg==
X-Forwarded-Encrypted: i=1; AL+hErF+wLH/UqY1rHm/QWZz2xCeYQuF8+Ye+h1cYq+N0ERaioY0sEm9nur9gvlnt65SEJBDHx6fJjttIQzA@vger.kernel.org
X-Gm-Message-State: AB4q+uH9a2o9jjdAd30sz4uAJ4l0tCNIK19OYBYDu+4tkN8GCeVu+G7E
	NC2J0i+t1JEJV940k6DP5My4l4AG1cFjeQpRHzDvSLtsHymI1pCds5LpZtqSNerrIiXsED4xMZL
	OKccaqzLiOuVi47E0svZ2sM6z5/GHm9gzgihDSrXfBiv6U68xv8YhE03DXTM5qOFp
X-Gm-Gg: AZFdTZcQHfGGIivrtfTfEnL41TfJZlU+ZckfR3A9axpP1LZOD/Ay/TCdzjRiUsU8w3g
	LcDbc34zBDR5Jx7/mk0BftvDL4OWi22uKlsgoXFmpPDnGb7AfIVjgbGcUTQRoQKrLp+uceG7Akw
	ZE/vO8vr6s5Cf1BU1FGrT2LYDM1dnz4zhglaK8ZV0MeBCsoZ8sp0huoXZmqHED5l5uOJjFJbYVx
	c23SVvZ7rQbNNZrlvv/xA5cjLrEr8eKqEh+54ZOGttE631OiLd0E8fkv23H2Ni5uiD5p8iyCHOC
	Buf6HD78rlWZUIvx0gItCCuK7i1bwoxKkPa72hQnuuJv1LavnazXAPGV2WYRMtwq+TWLbgnGRwf
	M8Ow+gGqm5/DG0q8NpMqbIGjxhcDQoft7cbYqz+cvkDP9rSEfHio4jr/mnvBBro+ty14mDTWbFg
	U2CFHWpNmfNon1deAbF9xt0pr+m8UGp1HtmmlbzTAbBMd24XqJKj3DQDEzoMaPwH8uhfB45i9Zd
	Q==
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118285e0c.22.1797522771538;
        Thu, 17 Dec 2026 07:52:51 -0800 (PST)
X-Received: by 2002:a05:6123:a5:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1bfb7c4c1mr1118250e0c.22.1797522770963;
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:50 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:42 +0100
Subject: [PATCH v2 2/5] dt-bindings: clock: qcom,nord-gcc: document the
 Seca GCC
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
Message-Id: <20261217-seca-gcc-segcc-v2-2-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1511;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZlCLci1zQMH9byqHIf9kFDw/oIh8HO6HHj7T9yk5JDg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLdIa8dwyzb5NokHjzM0cVuRSGZjz2G1d4S
 kgwpSLn11iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w1ASEACcxA4VB1kdDNYEkrVjWIlO9s+ZGiMoO7eJUXsnZ8IyBO8+jywezdcWLFC03crEvtnMFZ0
 xYWnt1e3nh0hIlOE5Ysub/XqReIZqTltLzzYwiqKzjyGlpjAoTDN2FuFXlnKes3bi/kwuC27VWO
 Fw3vLu963mphO5OKXKj5FiN0zGF6O1xFE0wJySUYWk2pzpibj/2usT4MfCWdF7sM5niavCydzL+
 z9dB+O3J9vKAPDKBZUQaxDtDfiZZLMe3zgNi1ZwaRZATb0j3x1t0C13GtKj9ybjNTEBzIDGqazX
 nJ6hSc2rx9Y8MwJF+X4ZkVwy8hs2VhCWvAaaRpqzLANRBv3xlwr/68TVPvu6W9pUEYHRzTOMja3
 GIhqwbReLYzoItbLtP6mARzr1VkZMaQ9AO7gJfxQtIuGu1A143IlUDYSRbMeHDjxaGxksRf+bfu
 91nzXHKw6X2p1x1HTojVxkB9wg0SFjcoyHskiCjHbpaneLYnj/9H0GOEuGr92QiQvGpq6O+YSrT
 L0icImhKT6GSkeHsQrG/E/HPv2kPwX+Q/mH09W7EqYFyoic6iYQL75KoPLYMZL2N9oqLxHuJhwH
 BmPQ9QON0droyKw3qnIws7EgqlzcZbcXxXPcaQiMC/rsrUbOoeqrptnz5E/C7wGkC8s2PdFsrwr
 AXFCPCRpsgIiQLg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: uRJpqv_98J_dGyBHTXW9uxipAyNP4BHn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfXwonrx9Xz01VE
 lgBu7PRObb1iCPYqXrXwynsKnycU/TO78A8jqmlcJ/A0HoLP37L/vcRRBqCumUMYUSupuP926uL
 sA5LEaAjRuMf2jI0O7uc+hCAVSF3l/MiqFSCGcAiad7ySsyE/qvaODZKOV+VE1lNHEBU6y13Gkt
 /8RDihRBC5VrJwJ2zlOGCrmJ1qW17c9LbnZEDxwGcpnI8ECMTxcqbln2wGNL3CHUuFbtXwCw4iY
 ESVr5AFClTvdxGhAPOMpV4qJ5koDlHLmQkfb31wlm1c5SW4Y7XP/sFBGRWLmxoXYnkdDxqkK18D
 VojK3++29hv5CutXJRwqLUAco6t3rycXTfYRKq6WzemL0H9zGHYoE/753knaDUcDPGZcK+5W/fY
 czlf51jk5NCaEVZLUtgtO7UVpAyBsowVI3JdlaZXQ/zn4eB7WCao0aEBZTDFdMKQtRaYJogd8RV
 MxUd1xdGSMyG3+AGRLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfXyz53qAtL9vSx
 L8iz3Vm4NecNpObXcfAE8D3DU74rTQ9jD6qyu0QGBZXqacV8bol6NR1GyeyDwYqzBsq6130TB6K
 O3WprapfX9Te6jt9LknfveARllo8mjg=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b240554 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=kPAh0rT2hG1j-evoSlcA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: uRJpqv_98J_dGyBHTXW9uxipAyNP4BHn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170063

The main Global Clock Controller on the Qualcomm Seca SoC is the same as
the one on Nord, except that it lacks the QUPv3 wrapper 3 clocks. Document
it in the Nord binding, the clock inputs are the same.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
index 148bfd6c75a75..1f6b3fd18517d 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
@@ -4,20 +4,23 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-gcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Global Clock & Reset Controller on Nord SoC
+title: Qualcomm Global Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
+  - Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
 
 description: |
   Qualcomm global clock control module provides the clocks, resets and power
-  domains on Nord SoC.
+  domains on Nord and Seca SoCs.
 
   See also: include/dt-bindings/clock/qcom,nord-gcc.h
 
 properties:
   compatible:
-    const: qcom,nord-gcc
+    enum:
+      - qcom,nord-gcc
+      - qcom,seca-gcc
 
   clocks:
     items:

-- 
2.47.3

