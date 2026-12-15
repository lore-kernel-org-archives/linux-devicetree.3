Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347907;
	b=RsoliCQHqtnFASNze2Ceprz7kJVlrku7BDSaTTRyitFK4QzRAibuUaSF/x/bUoM6KYhZ
	 ez7o4AWa/HAs0axxzt77HJ6EB0TdoYQ8oDrSecQmEzSgTLebWEJCRvu6amYE0nqgp6hqH
	 ggG9EEsOvoo/uvpuQS7A+K15GXIuZ36z/aJqqgU17ZX3LzJv+tCuyt7RB7JU1yDSIYM4Z
	 XuwiyWESJI4fcKILCrT4zxqp8mraF9MmEY4zW0cibp5q439BfxOxaKgTYfAlYcFLAKNmh
	 obGL0takYvBiixFYKB7MBPY0QMwiYFTyBQ+nA+ONasYWMJuRK84PZ7GIyN7EA5Ud13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
	b=R+C77yCsvRs/N/LvcjOXIwCWPEM2MFC7+Rdoo72e0rqIOumWc55UvQSouY110zSCFSJY
	 YMzPU1ABUZ6Olb2x+UFFB81Srx7EVMR1NW+zE2PmDMlsh5hT0rgjylRcnuqfbOjIy6acE
	 ekXW5C6dxgd/xcif9n44WbGsd4XJjgdCw44MZLb2sxgLNvNMbFakcBIRVTVM8RU9+1UoY
	 KZPA48jEmcR57nd0Ab7/CHKFOaYqb+5Wte8VnU2jWwRSdd7WaDKWOPr1ra01gDbApCDSj
	 XQCFZu5CP4iTz/SXMEtoq2A7qx7WegB7wnHUL9oqZzVlXrZE5k34wVkKjY6DEvisTNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FFF606A69E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FFF606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1CMJ2602842
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:18:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bRH0L+3oLOaqHTlv/kKkpi
	Q7tJ828FQmaEShp/5IwxA=; b=pC2L6zo6mBllckQAUmYpVxsQ0xBM/kL4ci9ZI1
	A4GCQHNuG9uYdar5tjNC1+KN9S+rAI0Qp7U/kKfnHKWcpO1r3egNDwfBoxnUMwWw
	bk6tkhfrXlih53vyFIiNG9sVOGt6GdPfMeIeBcZ7dt/PJoqE4Fbn36/AskVKe8hJ
	2pjLjJGlpLQOl81fK7zv7MO734qOY+3Ckp3IrZvvabR4+1x8si8LvnbY/UtxGBhD
	sl2EZtb6YpJCIoZSJl5cryJFKiQFn2FTVhI3dIT7QZ16Ub8EAStmqPenggC5dcKX
	GtOczR1pt8ZJXw7/pBN+eEpmrs8165ncZdA0/wKFMyJuC6ow==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma288c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:18:25 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03d4c196aso886172e0c.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347905; x=1797952705; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=KnssbpcRtjia2vjwzVxSS9jKWzi8liy2e6tz8LJBvt+sXImevdediINVImv17+m4Qk
         M5+JuJkD/dejMWSvTVvaLUnM4tQTNQktPCxv1TvdEFwo+e+CpnGntmp09Aawp3ffvB0e
         fCOmGeqncmEUa8iZkyGPHV0OM0F7wjJeRUAex8suBQFdLDB8fooQIX9ujncfaPK63FFA
         y5BVFpPTXqpjuJy9PV3UxvSpCCtV8VlcmtM2wAOD7b3/IR7VOoy7fAD7EroSTqkcPIF4
         g0Zcx6fov1nU3mA01nUYW671RHihN96dpceUROuyw8dEOjUN7mK0VxQVVeQO12qUGI75
         MHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347905; x=1797952705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=kdUUtlhQnaaizmpzQ8jvGyTcLKpBtoCPJ6mDDjHFZmDz9HMjSg5oBHMZvbCL5hfOv/
         RybsT89A5eGbmKwCAaeznlRk8CLybCfymoRfkOy5FdKBlK2k2vxdtPzDwdPIvwV+jLey
         l9SsGLWSo66VN6o43CNQBqysg883ctutWj7L2ntjstsTgQsAjfyi1zG0SAxVYvVR0iPN
         Q0OZbxPttqK9bZ7D71h+Gdfknu+H7U2ilgRn0LSeAfUQjyUtytWGPoaYqgNqbQBEPGQn
         dVx25zEhHyIoon9/lYv9bBClXxJxgh55ra7Qo35G1tpkjO85q0kF8qaPSBEwR0CzgthS
         rWQQ==
X-Forwarded-Encrypted: i=1; AL+hErERBeebPdpLACKw99/oYNaxGf0cIJTNfC5OOjXiXHSEJyteJanx+J+1EjZG2P98xNjRVBwY5TPMXXcY@vger.kernel.org
X-Gm-Message-State: AB4q+uG3bi9OdBa4zZ7if4Z1R53y7/meHwDsnMA+FEYeZcJh9zzJLqz7
	misZoBfQtDovHOIWA+pnkn0e6ZxTQTcxVNV3e05aGu5gulQWxWHR7tgepeyf89aogqGrCpXwMsH
	6HagEs26rnp2RBi6JDzzCFnOQj+BiU++tJTaQWwUgEDjeLNBHBxYxriYMNevZ0URH
X-Gm-Gg: AZFdTZevvL+SR4P7dcVLGTSwrekWgBlbD7O1/QRn24U6BKV1tyEKoI2nhgTKjNsFoTe
	UmxxtNX0GQ7mBgrKNNJIGQmMMob88vcPzuYX59hokzzK6QTnyHN3tip0R96zFxHQJDRBeSTv+vc
	6yU1YipNHWWvATNS6juZ6BuwmQMVsCGUTAEOaWQehUx/D6SDJrJLjSLjGUis/KU78W77/UeuHNq
	ON97tOBXkAPzjKJQ9qFWH7F4UxD6NkFIIdRvRpF+YdzbYImLw551c/69JwdocT7hjH/zMsJ/1dQ
	R0uOEfJR22SXgTRtl7zwX4ySpUGQvgSlby28yjKZ4+Pz4RdRBB1N9zPyOTB7AK57y5Vs6rAZdRz
	vrMKwulOdyJGMc24MjH5wtUZNh83LIkIgHkcrPoxjaWhrwQj6/8TcVj6xzor39YHlcw8gwdV5MX
	B7kswkaVVpTr4nLQMWH2XrmGbKkF2ab9NtnKh9bVn2oZAd0fyFla/l6RoEUtpZ7B0d+55n8a1QW
	g==
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524519e0c.6.1797347905131;
        Tue, 15 Dec 2026 07:18:25 -0800 (PST)
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524501e0c.6.1797347904664;
        Tue, 15 Dec 2026 07:18:24 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: qcom: add the Main and South-East Global Clock
 controllers for Seca
Date: Tue, 15 Dec 2026 16:18:18 +0100
Message-Id: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADpaIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eLU5ETd9ORkIANEpqSmpRpYmBkaW5ilKQE1FRSlpmVWgA2Mjq2
 tBQCwx2flYAAAAA==
X-Change-ID: 20261215-seca-gcc-segcc-defe0861386f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1494;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=up9XBwQ4Ukkb0efqtM17Qqr+9mMpVrBfNQBmvIExXWQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+ucVtL9qq5vJ1WNHxs6xd6O4UkabBrYu7M
 8q2awScCTWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w5NlD/wJ4Jzn9CT6VVXCYUxrDQmeH5yjH/v+nBf/sgF1J9DSj/8QGHouwz7QJU9pcH2Ak8Y0N9r
 /M6sJ5UB6GXgYTjWmdKR1VfGa005wvTgYd63ePXAB4KjHS7xJACIyy7U6jhG987xTETb9AxekKz
 xkv6VlQzIGaVLwGnw0FJ8QYm4DPR3oSi9wAgXpIUbRhDYy8ygC1wj7J5xK9VxDf9sXlFz3icX+f
 lvqgRr6zBxa/3G7cTR2COd+kV7JYbHbFN3nguuveXfaQrXisCIx8mV7EuiIMjo7qLd4odkKqCaI
 C24uNH71fnLMIVBR+Xc8sIq/9lD9WzIyrPYDQPuPO8eytmbo/az7vd4Z+vK3zNHv5OOGRAr2iQN
 GU1gkW58RTxB9HUFGYuSI3zoKDisBELQC7Mib2kM+3S7/tIIYRMiLVi5TjEEXV3TbnaPzINjQgU
 sQqOZT7chwmnTmRdYdWXvGRBYdr4jLG/n8QKqTEqKLS9PQGzC7on+lIOdFG0qKPd/pY3Jl1Ys8C
 LiMsqygAUI2s9JFfQcPU85P1F4O4B9jSWbRk7bVJU9cPIAbZjbJV3J4HW+BUgBF+CNc1oL3e0F4
 w62YRqe2K15j8rZA/8Dppl8grbbZzgroisSukABDTkr1cLdn4w3uycXht5AQ++JkWG4l+G/4Yd3
 GOfr6ui7SaVhHwg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX4Ge3pUcPbK4h
 qdRX8+QpKFsEQFFPrnCl4PjunC72AD5WVKx8GdERWE1GsmOWplcv1bmoe4iS2OLgnzjlo6WwJSy
 ODcS08xXdp5yKH7oCIP9VmrpcJW2Un4=
X-Proofpoint-GUID: U4j98gBecupEhdw2-87E4Bh80RXKksW9
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b215a41 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=rCkIDCbRJlG8v-UPw7UA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9Sa1QPkuwf/k
 arrG0f8R2pnSjPqZ2KRDDwUzp3z7YeD6I2xWQZYYf1r1OMQvcQ9texVes0ExfiIadhYcwEQ0F+m
 jERNElbYuCdySqMFP2smZuHZ6UKI2kPZbwuYsWRoRLxhErFrqgp0/y1rPoJiQph/1wrdOZPCSeb
 a9VaX3U7tW0R8HmtDQ78sH+BR86OKIlHGNZRRqCsjVy7yXAJHIOfpJRdxwdN2ntIlUENrhTCjad
 6Me9IS5OiRs8b4qFVuHxJGvnG9HwB8Y3/lCjnBcWJm5ErOyp5IeYskix0ume4rcjC/q2LrC7CZu
 lLF9foMIJtwxBYqyGLHy9s1y3cWldRAr5UUAFZdd/HAapfDvenfZcuS8GX3Py2z0/tzeH/j6sg3
 F1DS+vDf3Td3qNKyUGqq7LtfTrY2XeU07S0I8d7sG6AITd03MW971cedDf032hOKmV27EhofFlI
 gydt1H8OCj3H/ChG/bw==
X-Proofpoint-ORIG-GUID: U4j98gBecupEhdw2-87E4Bh80RXKksW9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add DT bindings and drivers for two more modules of the GCC on Qualcomm
Seca. These were not needed for basic boot-to-shell functionality but
will be used by later features.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (4):
      dt-bindings: clock: qcom: document the Seca main Global Clock Controller
      clk: qcom: add the main Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca South-East Global Clock Controller
      clk: qcom: add the South-East Global Clock Controller driver for Seca

 .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |   58 +
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml |   57 +
 drivers/clk/qcom/Kconfig                           |    2 +-
 drivers/clk/qcom/Makefile                          |    2 +-
 drivers/clk/qcom/gcc-seca.c                        | 1716 ++++++++++++++++++++
 drivers/clk/qcom/segcc-seca.c                      | 1005 ++++++++++++
 include/dt-bindings/clock/qcom,seca-gcc.h          |  138 ++
 include/dt-bindings/clock/qcom,seca-segcc.h        |   68 +
 8 files changed, 3044 insertions(+), 2 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-gcc-segcc-defe0861386f

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

