Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324431;
	b=Yc01oN390zQ87ufKEiA737GJuQ3/chQ6PcduapMktcZh1RUQBvEX5qk+0dQaCRxLQIPd
	 TOcfZUTFI+JjgjSCIPfQsG+Jw+peIDWW021UIyASbT2fdZAwyHRpVn5Wb8tG2hGyYnZJS
	 Cm4MQpFCOGV/udAJVvqD7O2e/t16N6s6G98CC4N6beXAqDKCWx2IwH/ssYLLWIgVLsrs8
	 1eb/84Ve9YW89R5JyZX/Q8WeWge2ogGb4KJUspTZxW+Le2m9d6oTsfutaMoU/33T2kQmB
	 hShnsd6VaNk/2RnvQnCsLUOKh8q/JIgyG6uTGSrmmKc4aN0kB0SVLoJVEctNuF9tgsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
	b=dI7yn5Zr5X+9im2+TwuKlcfFIZArc7igElrlm6M8NyV63NX+koukk/gtLTT3FqeRW3Nq
	 Q93GKUOtiUDMTuTn/4maaRRMcesDQ2b0/N3//ysVqwp6jOUS0wmWKXLw08XmE3w1cXsSf
	 PNfmtUIipVM9XckTAXSyFFmw551oGXRhwAcbSmCa9IJPi75F7aSDCMDi6FhhNXFY+/UZ1
	 dtwqKJ1b1M+58KCOEli1qgtzN4BrP/xMYF0j7Drmg7kJlGixzaM9lQZ7gt+jNWcbJhwI8
	 XpglP7LM5vIrWphvqv53wKEdquy6JUS/cY1r5uw9nAWLNczfZ1m3OepzOBkq6JUoOpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIffgQ2r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+kYZNJ9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F937606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F937606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIffgQ2r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+kYZNJ9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Gmdn726508
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u0e1OY1ZqEtCw76RtYXndD
	Rfctp/65cEYJ9oar+NOso=; b=IIffgQ2r3N3lP+4AZAuwx9bAwuGCqaE5pUCPAX
	tEzG7q35YTx3bu5pymG8r4NYHNzE0g6IU91isKE1WOl0m/c8mdbeetQYDqxLTQNN
	ppX/a6UlOwTrpAy/y9gri6OM968v+rLeww81mdpAYkg9n8HFNGMAnw9yuWjjFA2T
	LZ/8BX1UZVU3TOEbY72rkDDqXkPEVlB6llqjiNdT4gxnbangmLzNPJfLfCFPgaaI
	cLi70kESrI6jAYdNffiPWGcSxcVGwgvB4ze6mc9R7NXbbxa5Q2SN4wpp36AVvQ8T
	tFZtZNPP1ohL6kfF7An+MWAOuOsx5QIta+PGq4aSgSrsZB2w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsnym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so7587661cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324428; x=1797929228; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
        b=M+kYZNJ9rkhtUyN3B+ymOuRzf6IEISPP8WYJZbYw/n6wsBuHsUkTSBKnBxcwPsw0gq
         FV/BX+WiJyxZFNRKXzq6LXcbtxkIZU2DrEc4rJltVAUnoVTeSv+C0wKKdmqdPvvSitrD
         jo0Ho1M7ZmrMLXBW6r+QeXXsup9Erz1mHW/D4CrxcNQiQw6+YXznUN4rN0+ppOBsF24Y
         8Bim+jxTVL2+J21K7HEZrd83sTgQ34+WfAAZALtD4BlPsmYqE0Xz8mVD0YTDlamMFuok
         RQkv3kcTicbYvbOlaNAOwgWbwoQOKLkjyldmAxfq69yWNPLXMHPNtd8Zrs4Tr6pks5NA
         5RzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324428; x=1797929228;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
        b=P6Mxb06Z47XrK6OKhSDc2A9hRjMo4qIl/xdafrQD42recnOwrC9HBftsrXoo9CWXKO
         FuTgSrHm7VrwFe0whYASf+FCATMgvWewBKblN3Qq0f5ZwgoxTlmIPgau/1N4OqD58xJC
         IyiBpO1AAdGJN7bgL5xtYEiZ4CEDj5ndZpRFwR2DyCZASVn6sPORn0CcGk0UbV9Y0XZN
         fM+0LE7Ky72ncbrZQi1FyHexpAYYvBZ9wInebuanp2ALfZdkyP2ovhsedKxrtRU3A5MN
         Y6pm9mKwmI3fJjqmaie00PIB8xTvg5dd8l5CbGMoabZgo1ux90r88ho6rNaTdx22vmC1
         gsYA==
X-Forwarded-Encrypted: i=1; AL+hErFPS3LvfV4LmUTt33xBDWz3pWdca1Hg5tPv7KPgkeQo3Iy2ixHSlf4XlmwVx47FTaYwYkXctWvEKySZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9/rhVgmoiA2SkX8L+Op2itYzpugdw3omvaxo9np8OGK9Ybkqm6
	UDOKe2ZLGP+GqPPWDmPdvL/itueZG/JNaoB/qB2MOZ8YCZS4CH8eWHx7cFyZ2Gedz5Ld1u5VCOp
	aOdsf08AA6AJsf5aWgCNCCJSlQuuN0aiQ58R3QHcvbviDX3lAtRbtJF7XvOOHtm++
X-Gm-Gg: AZFdTZe2V4GNCcWkRUnP8CRi7rvzfj1uZrqNxB+xxg0sr+4VcuWMOLzmetB/c56hL69
	KWRN43aIgkpt+M2xuQc8oe+kZODgTlKwIJf2PG9qbfr4dM3RP9///coL8AOYcReNOCL+3Qh5CRU
	05hyzsUjo8CfGzfcjtLWzl0Og/Ag0pNzzbDZVGIW5fxK/u9yLbE+GvA7wn2CRIz6UhjTd0PCx66
	0JiREZcNci0HfJsKs/RtcCKmxwOzG68u3wnNokSbv55D4vgF1pwMuVOF/9jjTqMCfW6Z71swbyF
	byLcKKKy0szcpbHTb6wUoJQDnsMuY6eLdKatH7Zl2T3ds7zZKjAgziM6XWMxbjChuZoon4lFoZn
	sEK8LddKAxaF0k1TcWAP/s5GvwniTHYpHL+3+fzEvx9uz5OkUm1GeY4TEmIFi5JNoIIar9u5ZEP
	9JB7kgLht+rib189+UJL4mUg5j6w/PItd2UBKr4kCJ9X3sxTgnGnXO7PJ9BFmTwMDkEZOgM3fRr
	g==
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr25280011cf.6.1797324428316;
        Tue, 15 Dec 2026 00:47:08 -0800 (PST)
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr25279711cf.6.1797324427867;
        Tue, 15 Dec 2026 00:47:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] clk: qcom: tcsrcc-seca: fix the naming convention
Date: Tue, 15 Dec 2026 09:46:58 +0100
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIL+IGsC/x2MwQqEMAwFf0VyNmCDivgrsoeSfWoOVmlkEcR/3
 +JxGGZucmSD01jdlPEztz0VCHVFusa0gO1bmKSRPkjo2KGRT/WsyrNdnOIGVkCHuUUj0lJJj4z
 i3u30eZ4/Pn2on2YAAAA=
X-Change-ID: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=iOzKECejPPJf/tHqHAsfUpJixu+gnVFxIsfn9zKFr5Q=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6G+qt8LWBEF7Zwk07ergIOqnwDJXbnO0Aae
 tz/B8Qr4meJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+hgAKCRAFnS7L/zaE
 w1ucD/9q+TJa/j1xdXGV8hV5sek9+tINdrIdiiR69V0qAa5TXRW8/4gJnPKJgRSF7Fwfz2p9+NG
 moekfYVYw0SvUhvgqPAjd6lf8QOysvJf19ev5gcXBNrU7lPn3o0hz2qsjWBze12kUn0yS9QaSUS
 QczjfxTiCbV+Hzxmkb9+T1lbqtYOmUc2FTKqgo2zEqAoEF324KW8kT3+mMxegbNdkxBqVOXqLdw
 H1BwCJp0paKCxbWwvY/f/2oh5/43O5XGg1Hx+5O9v+2xjY2k0ZaNXLvb0TIcIE/3vOpNszOxdsP
 JtIJ845CYy4OMTXvz8J6ag159RcYnxAOB5znZz7VbaooBzu5tJ5vIABbXnLG2Km1laj6xlELnni
 hTW6NLU5KRqa72UfgvPdFwNjNwzQOH4vgo8C9pjM0CnhLQ5lXs07UFOHirPZkhMWf5qcQ+MQ/W2
 CvcyZB5A0WhIJARd8ZLk6gWsqS0y4UVhekW9mAi751ftHEkzqmrmnaBL9rRO1pcLi6G1srojhPM
 4G2cSD1eUuP3Ll7izo6QqAnUpNRxtH4zWpzpJO+DdZCAjlJvZwGnj10iwsXR+b+McAixVoXauwq
 P15/nsxcMHOkDk4BZMVtfVRQVnyyKKaKwC07QOC+fNmNMSLxaF65eKZvebbw1gRAKbgHKOnM8nK
 9MupYOzUl8L1zNw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX1dxNR+09y7K1
 LdUL5GqNuw/W0mc/augOSVNTiETV40+k0c77/fHRYYS3JmohQ2UfbfF8oryFl9pxmDajHmSKclm
 AVRBn+007ubRJyWLG6/PHlyDnWQKRSaHCCMXGTFVU42WtJIOAhc7J2aLtLCrXEcUijy+2jF10+z
 5J2M3dVzTRTzQEsP4YV6CHNqDvThvFr1f84Tw8G5tYV7Q+uRYLah+rcK1nmOhtmmPVW18zW2Q21
 UUVyDJjE56K0qTYasiPYmaAl3r0c3BOWeShxay7eyT90gBqHBZdE2PZpzLGjVDkeUmT/UGF74V/
 NARsSN6ZckTk+gczgJuvWAhbDAYrjTWrM3nbhPVfNrvKXQ3Vr8lX4BNzCoJHIi5xhep70YL4UWV
 2Porhrdatnch5hogdL/7I4/E7W5Ej4PyRkchyqXp1+tTIba6fm7OEBRHaf04cxKp1/p3bHxMbW7
 uS/2nD29X7wJm5THpvg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20fe8c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=bqLESdKpVU5AfTaLRPIA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: LVqYRRy43w1P5nqogQkf_K4ejXWCdNeh
X-Proofpoint-GUID: LVqYRRy43w1P5nqogQkf_K4ejXWCdNeh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX3rbfBiiQVwtJ
 vVAOcfxP6py1r2BqADef74G+eIusmq7c+spVkd4EmgUM4imyKGyfrMYofDAsFTCHMbqYWPsqzMj
 Y9X3/p/whvhlChEzfjfOTErtW4jJb24=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

My brain must have done a silly when sending the clock drivers and
neither human nor clanker reviewers noticed: on nord the TCSR clock
controller uses the "qcom,nord-tcsrcc" compatible while "qcom,nord-tcsr"
is used for the syscon provided to the SCM driver.

The offending changes were queued for v7.5 but aren't in any release yet
so there's time to fix it. This series fixes the compatible in the DT
bindings and the clock driver and must go into v7.5.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: clock: qcom: rename the Seca TCSR clock controller compatible
      clk: qcom: tcsrcc-seca: rename the compatible to qcom,seca-tcsrcc

 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 drivers/clk/qcom/tcsrcc-seca.c                                      | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

