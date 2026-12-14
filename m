Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263066;
	b=p7qe2u7HWbexLbQJFiLqr6qgsT/5kjHhLMzdoxIK88oyM572baXrvcfawC6wIW4aslxJ
	 8zcSOgKGXqZMGUWgfjZGvgryPb1vUU94IZkYLe9PjfB1LdFtXbQr9LQEqDJW30bnLwXYE
	 /cUiyuCQzUWXrDp+on5+igHEp0Rqw3neIlcI9fgIGm5KXpIxWdcpYZxLoEXqgfCQX6WRr
	 v9KoOwltnIh6zVLpb000kYaaoBJ9fvO12JMooC5z55OD4glz8R6OWqiqtcNXhOB2xr4FG
	 MED0hPyNZaXgOkrMVutStYDguoxj+4folpxOq99JZiYRYT2Rbiex+zTk0QaY03Lmg4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
	b=ZETfe3/j2xtNYK4v4UdUX3wEG8GEWE36ZUwwXTnmlF42+ugvVBHQXf8/2rcnnxmGd9AX
	 QLuKeLxy9Ir7evwlVkgQE9ztNiQ0FIuk/+Dquccawb/uxjZEWiGLvClWnYtJniTsUvhlB
	 z2TCuEKjNdGckDiLFapFH8HkhbVCviwOy//A1bFWXr1/XhPQTRzLYWeCsY31l/WrJtgOD
	 BhQzNbB08Tr8+6cHMNc1HupMhJFfeyCNjTaCoECxKMu5himdkfZWdht6NF2rBc8JST/bK
	 scVEUc48MwdP7sWLimCJ93jANPfEe71Tqbotj/fnz1JzltGFk4Ble3r98RrW/GCT3WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J3Qs22Cx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ttm2UIJ7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB726606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB726606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J3Qs22Cx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ttm2UIJ7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjpr01411714
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=; b=J3Qs22CxI6iv7PaJ
	WxE41cUjs59/aB411TDMmv3xQpA91yWUVJ314MVJ7EjnTaZiRddEyPsZDig852ZT
	vnf33mtsXRLz2PYnJ2aTafq/K7Mtz2uyfz3DOHDdd/8VM84IpL1mOXvy6tsdGlCI
	WYVi0fK1nPHCEFuBRu9x6K02Lkfv2FkjTcv3e1MYML1o0dFUO7GpUby/FsUzbRYa
	y2lC5ztVUiwi/2H/4rA5ev4yYXLHgdiLofOaX1VP1JX3XsOCJt6cAmCEMPYD+8c8
	E/puQcAb0wceuMwzeSwbnaL0IIwsW65FubkQPzl2pbUgcuAepuj0G7fKFoFr2AES
	ex8Zow==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs27s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55fc89a25dcso2703771cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263064; x=1797867864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
        b=Ttm2UIJ7uvVw2UdhWKCHS3hlrieb3wP0AhGnsVCn3mZD+LOm793C+/IVtku7wkPVLv
         pAqYH9y5yyvuxYSkwFg+TqvdsNOqSLMjoGCIo0AuNXoA4H1jyVTXuo9ypbt4VskmBhVj
         M/OhplaX/gOxGudutjJlgSas5B/Pc8Q9PtnRt4RfDX8W2zJBYZsT4nkq1nf4SRjgLUZ6
         W5o3V6+4T/GbEXbzRYS3PnN9YBHBY8HcKMB5TKLWLQ40mRMpYqusslpJ5Lt7u/FV40td
         JqyD7q/L4vYU478XUGdLmGnnzX4ZWLGcHL/6OBMnp0K6AZEg4Mjt4h3MQg2yuHfkF1tK
         VuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263064; x=1797867864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
        b=TLEDIMSg4sojFmtMoK4F0kom9w/JdnMVjDIkab0c8+ki+egjYLwqLwOeGuCVa3YJQh
         9k8ULLYvtKb5Xy/dDmwFhtkjN9cKlYtkLQrHvZ6PSQCYeehSt2NmCZoffxUpzQIVaK9U
         POwBHhSWQ1HBehd1/1qMXctPbKQxrlvV5LcWj/gHf+wt5IgnNbqVDl29TkMENRqaKmVy
         0nSDpgitEAko47XqqOXxQB4LlvQhl4MKdWl+mky+n4KTz7Pca2Qt3TVKPGpgthNXWmSK
         GDjPy0dWOWVxHpd05fPuTSGMm2rpLFPXC5VfNxqZln1WtcEt3Ykn+2UK9N+OGAlQGc3/
         EwrA==
X-Forwarded-Encrypted: i=1; AL+hErFHx9nA1dYNsaohzwNEE5Y6ZBwhz+pUaVXgk7zq+ny3I8lqSXxAevJO2uJakd0D4mr0g3GNFBBz6ng6@vger.kernel.org
X-Gm-Message-State: APuU4Z+X/1OfPVeytRJ+YAJJaUvAdCGf9ty3+3yJFCWoXUg9nasDnuHh
	osQPcOOjC/dMmVpTpsAbZecqJA3c2VZA7paOIP+CGhJQEs2AW2NXVsSR4ijpH+nWPW1XRDlOFUE
	Weuu2lxLr/lp8JDXxGc83xio7ycCkNqlySzO+Es6xPOeLEVW1I6nzTkwUHUqfSZp6
X-Gm-Gg: AZFdTZe6wTcTm3YedRggM0YrqlWHhhWcGJB8MC/z5JjouptrI25cUwLl56qXQa/5iwK
	hmGKWSgUfISc/F6FVW9TGLdi5suSreUDEPTbkF8HVvqnDV4lRJLif0mfpj0okdELFm7vI80ROvF
	FpNYr+RH5tw3hj4+pvx+A+CmqYj83NCNpLNMyo+9C1eQJIKN/K7eLFxrFwghCz0kCQsP9sXhnCp
	y8uCXavTSbkh+D5IloquFMLLo3DPtBEPPgdEOElceMv2ZAop4XTkKcUx4P9KkvMLQa59p4p3EBm
	mw/w0sAwAkIaHtjRTLIXG45XvlaQsZ/HRWSZPc3a1AVZf78ZHFge3mghzfcQE1BefhaCpkuk+T2
	oI1kjQP8IxzmsCj5Gk/4y/eOfSjnKgphJK0hqWx9Ltrki1RizrAUpxXtJ3jKd1qTcUGMOfuGsDj
	HW5+aSzmVnA+U+eewc73znAd4thQqt7C5PS1OoC8ixzDnICzqkm5JtD2uSAjNEXjVMwHLwxIBF5
	w==
X-Received: by 2002:a05:622a:345:b0:55e:b0c7:532 with SMTP id d75a77b69052e-5602c18d740mr6940711cf.22.1797263064170;
        Mon, 14 Dec 2026 07:44:24 -0800 (PST)
X-Received: by 2002:a05:622a:345:b0:55e:b0c7:532 with SMTP id d75a77b69052e-5602c18d740mr6940231cf.22.1797263063620;
        Mon, 14 Dec 2026 07:44:23 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:22 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:15 +0100
Subject: [PATCH 2/2] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy:
 document the Seca QMP PHY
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
Message-Id: <20261214-seca-usb-phy-v1-2-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1127;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=7raBBpm38YLYgHRdGkblrJAft6EXx33+sGLEpQrycNc=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QnM67MBT2/Blb2HyFTgMKvXeeUuf7ve2UA
 juoJoxdKYOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w079D/wKLi9FbErmu4qeRQikeOHyKgYRmleyRyaiDSxR5XZjf8Jg+UBes60JxyTycuXPnmGfh/9
 PayS5vbaDiQe5MpcK2FzizVNsfbPkUDBzjPQzGHu5pmLOeWWUqd1TRrx36+86pjJP+YI7VrUABM
 GKukHM4hkZhRiTrrsbkE49qIokX9Ap1WZxOZZPjPmY9zFOiy6I9c3XNfWrFdhBkhMbLISv6qnlb
 Wd9ArK8pkJje6bt9NnFIWaXQRe+aBPudeDr96/ewAwq7AFAsALK2ZewIKCQvTwntPVOcfKkpJeU
 OedlsHXfSASZ5j/KggxEV4H5avIwXWcoXF/oJPHcB4IQgCRANuMC1RR78d8saHq6r4aAtehbgmO
 5husJmp4HU1LdMYrK1BNqmUhOhaEcfv4rWqEdTBdYnCMpg4cEJnE8Ahv5k5e25reUTZetmtqXjY
 ZvPgEubEGNkIPq8gHMfVHYWJaodHXBxlemplDBVlAMtKPeyxcqEKDgdn6x1KbFSLk6QrIDxYS/h
 EE4o1NfZMQ7RAKzSiHhh8bCq3SqAa8gElp4qg8luSrtMUOEWqciMkbs0cplKxEEdFEDJhsc1OmN
 fH3n4sdIVE7w05XH4FhF9vuFIVQGH4k/c4oTgclrNA6g51Y5uT/gK2hYqUdcuvneOHc3UU8O8ei
 0qt5vyU8iILVYsw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXxqug/Ec//Rgq
 ORey5sLFavhX6HRZH9UwWFQmh3PapY+mMF0Uk2hLtGgeYFh+gc8I9lSCxauI58XvnEFrZXJYmM3
 0uzXHV4Q8/nrAljNd8Pp+mdDOtfzGJjsM7CDu+efsAtXpI09jyxBS1M5AJ+ooty42ez65B7Zs2N
 1hkONQf67YjkwOIp+xV5Xai5ZoSekmQ5R8/38UGrHpCrbVVfFhwqYWx3yh2CG2IFTF8rAy8fCXI
 INvlqohPvoTZQT8Ox18euqciDIVZyi2CaclOEVOTiCW69opXgP7cBKlUYBYZCytHjPJppIE9SWK
 sU0WQ7xlV6jCT08f432IRecgFZe+Bqve/5dUVGPzB0FcTzm+vS9wapjYg9tpjLGUrwW6JHvM88h
 SveBw3zMOkiJWSgjoUaqW4ONqMvpzcgD0tyysfdQRLzicbItdrGpz967wXdSqGaKm5fzkWNAVZC
 LjHhmWWXYfBqFy/xs2g==
X-Proofpoint-GUID: wpliiFelspl_jreCwxeYKB3fsKCZEyz3
X-Proofpoint-ORIG-GUID: wpliiFelspl_jreCwxeYKB3fsKCZEyz3
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200ed9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Ja3b-lu9E4wbHkVJU7kA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX/jmDnVAmGxqm
 CosJEfA5SKw1mNubBiWXsLx3brbNHecpeXLSqMsNdmxZ19Inw4RFOdKdz30okgic7hKZiyTuDDA
 09r+5NNNkT5pnQ/lySJgSCkGGMSDeP0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

The USB3/DP combo PHY on Seca is compatible with the one on Nord.
Document it with the Nord compatible as fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
index 13e64fe510b8f4218bc11e1c92e87ab3b02d5ba8..be7311420153de90b7b884b13902084325cd48c8 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,kaanapali-qmp-usb3-dp-phy
           - const: qcom,sm8750-qmp-usb3-dp-phy
+      - items:
+          - enum:
+              - qcom,seca-qmp-usb3-dp-phy
+          - const: qcom,nord-qmp-usb3-dp-phy
       - enum:
           - qcom,glymur-qmp-usb3-dp-phy
           - qcom,hawi-qmp-usb3-dp-phy

-- 
2.47.3

