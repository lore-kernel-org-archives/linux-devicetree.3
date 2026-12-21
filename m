Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861837;
	b=pRldPQ94WDy9JEoUZhPEspA77iVFtkKgfbVYieZJXH0/GZsCFph4Z1ylN8q21jjr0/Wq
	 OSkU+MEDa9nk5cMoASnl/mkcQ/7hZBR5oe3k63kJ14qhpv+z4MvSAHGPUxpXoGfliiGcx
	 wzmG658aJtDrrCYMaF04Lz29zsTjTN47CiWkg+00XoLsUtMIWeD69mLXkOnwslJ0ArSj+
	 mLws2jKEqhihT2KjOSdvC5fxRcftkW2Wo7OZvhR0E+AXrrazff/T8C2s9dTPRnFXwjgai
	 bescxamUfI9w/DmIEO4KcdWruiup9ppy2g9h+ICYTI1A3801u9t7CKoINaKNmqp+u+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=;
	b=s5aYSkEJtJGqViIA1FZDn3uDRe4PaFDg0cM9/elM4g8HoDBqn5fNCMFWrMvu5J6DL70J
	 7GawjF9mMr8P4Qj8HTfFAzfFyh1tiyX25wEhXAZgiz0dg5vj2RSCA6GlJgTwq4mOvUxTC
	 gbGK14xDgBnSyariM9Ti+wV4LSxvOuWKemyelcFblH6ZevLwfBavxCz1d0ym4CO1M8R52
	 QajNgnYemEgL2N6dS4BWP19hPdNip5tDiuUFC51yVa0lBzWW1NzBhp1JF8eI9fC7PjAUk
	 jwLCsx07MMpQY1trMoDqyST2sOg6LU4aWTNoFZ92TGIdxxUXmg3BGYqhJK+EcxNBTwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCLCj7Fn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2D2A7UP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312D3606A695
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312D3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCLCj7Fn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2D2A7UP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV1tU1289195
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=; b=bCLCj7FnwO/TIqM7
	41ME0fPmWU4XTXxCdIFfvZ9DL/v4vnJ0/yt03au6Ec8JU7HoHm4eGwkbnVZMhvZL
	2CWX7N+Pe3xEoNclFCVT8WrJ2KfQtVbFRLeoaHZLO+6zKx+yQdFGrKuMjaD0+YWD
	ercz84IHig/H5ngpL8b5VjduxyXDKdwPxQXz2rPSrtsZnuMih2fztFPEdZz3bdlg
	UR7ImqA+fIoGhfXDWyL2sepOSrRW+tcEHVhzG4WQJqph/+wAGwUyW6aQtxVFTBMT
	NG4Uy3m9OL7vsS6yXKLelTIZjxCIXJtdnYyDnNV/lHXIsRMW2Jw82z+1AcG8QUur
	ju1/rA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx91pt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a18d4e2bcdso2646355241.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861834; x=1798466634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=;
        b=X2D2A7UPeR2JUJHtWe3su08BmYqmMbKu/dUloo2aQ0+W6N5nrFeEGWTQ3bM1PFWR6+
         FYLLJ69jj0TXhbMFwVQOfH2th91qsDlgIqzueQQkiFif27fglrIZq60DdjbEyVn7QWa+
         wLk3r/pAliBqjpPEKkJHRQ5b8WdcitZKyYaDYR/7dmJevYGpmMNgBSOurQUo+MA9IeU/
         TxZ1YsfxFa/tFXLMtK9wiqiLIEIu8mHa6ywb3MDn7KSC8NUT1QWMIRNv3P6JUAdjiANV
         vnErqt4Nd912ueBzkBibd72dVNapMzVPkzhkBoJdIBHPVFkomdtvrBIxI3E5nZ9SNXZ1
         hLFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861834; x=1798466634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=;
        b=Ld832SgvM6txWc73c8ruWn5frIRyCev4Tin4C0GSNBrTo2EcA1e0zj32jdRE7U5cZO
         Ro63mZIymN3SgglmeOiz23sySRjIJ7YJHQnNSk7GVjkRjWtkEvD7+dYRW5LMuxrSmZmJ
         kc+XQq+0SgkQ5IugkZQBb6V5ZUmoqaUGpzc46dirC5Yw4qizCB9dKzJjCdCTQOVlfRp7
         ZGCpbBED2HnrUilhQpOooEy4iBZ1/Ssh/LH8ew1+BxO9Eh5L2fmX7eExqrHmxBkMZ4/l
         nXBneW+6oI+PlvM3zoMzFwh52Dmt4W5Ult5cS7QzfUZJ8xf7PM7RNuSi0+q/esrWTLKd
         xBFg==
X-Forwarded-Encrypted: i=1; AL+hErGcnARKD3mUbpoUdgUzl25yXgyosYeJBZjCOynjBETF++FrqNKllsHPpfuDzRRTMwj+x7F7B++bSUrO@vger.kernel.org
X-Gm-Message-State: AB4q+uFTIB3foTi4QgIWYtCW0BpgL1mVYVgTIriZrY/LU5Bachhqu9fE
	7UiM64bpoKqNBekgZ9oA9I+QGcr8ZEIAAC5DFMJO3JrGyXcwsritpaP/JSs6e3imZK8xVeJ2ONP
	ACZd3afzxZHD/isy0Lp2NdMZ32qgBlcIgBZLhlXIyBqwnyqSR10CZdsscaXGgkhTx
X-Gm-Gg: AZFdTZfJPWLU6LE5trONHxXTabBC5g2wckpPyodpXaf1aJUakGjdejdYvYhrEqF1ZBu
	Ut349OMqp8C71gghI1UsU/zSO1gBgd3RDsV5KLr0RIiXA4S7a4iF91bXY7O3SDIfR7q+HBTq5mZ
	tDekBb7ZyYa8fh2qe69PcniXXKI9vkLqzAb8TKV8du0OzRBFLPF9OAKel0zo5DgOrXYFtZdtorA
	anijtErPER+bDnNRpc93dmrwY+9LBP4YpJoIpYQG47Co6vBSyAkDswisaFe4RdRKtZI5fQRWpnc
	FGSyWyPEM2YmkmmG1KfmT1AH+s85FpRNEwTzDLIyz66YiKx2sUk4a1fdaQJ31y1gunLl9Y6OTlb
	4Ly9Ca8PLWTJXcVz3+XlR01nKlwWsXq84q7GOBgBSH/xyrf7lxvpfz11LX5PL8dwQuyobkIFolU
	OK2pLwGA==
X-Received: by 2002:a05:6102:2921:b0:79e:373e:8216 with SMTP id ada2fe7eead31-7dd901a7b0dmr2156830137.0.1797861834096;
        Mon, 21 Dec 2026 06:03:54 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:79e:373e:8216 with SMTP id ada2fe7eead31-7dd901a7b0dmr2156742137.0.1797861833359;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm939442a12.26.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:26 +0100
Subject: [PATCH v3 1/9] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8533;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=i83taTxliXAVuJXfbymli7c8Ek7KRJutCAeR04XA3HE=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG+deJcfRT+3cOs0h8ZfC4vsIc8a126Dx6PN
 6LfE6Q+5W2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvgAKCRDBN2bmhouD
 186mEACPU92mcc79qlu7CT1VaP2UZfD3mpJA0T0nz7yCv8qOvSPxyxzSnJYx91ZCSpB2ywqAcR9
 DkGgkBKbOJ+ETcPBKHNWKj5PfbHfzgX0E3LlmzXOSj6d6cLEU69kjZ9wxNGlBNHJ6zKxXyy3s37
 6ufiZImwc/L0JtVFsPbN5x+kAoUzCH1OFVr9vWP9Y3Gdl7APaCvhOZnGEo6PJ9x627aFhYft8dm
 WJmC8rfwSKYsk+JPvpc+OGbkTytyJa17MzKYXuwbkKZp1E+DEAbnk6E/a1+H5fTyqZcwgwwJpMV
 ChcxyZVUkRK+7qUu8BFw+A17rDvnMGRAm3fdQJaTLt71RZGbOGx40tq8Lp/JNCBv+dpwYBBAC8o
 UkviJsBZJFP3AF5PbiA8fz7WWd6iWdL23Ifi2CymOnprjrbBCNiTC0nXQ80QdO5sf2wIa7bi7hc
 fynuAyCB7wlmz+5wlJ5ZF5Oe1Zr0pDmtRF7P7sNwYmok9ADJ4+tOtKCkKn7pX8n1NQ4MiVv7v3Y
 v0mx7A33UqQAIidO9z2z5Tdd6SE8Fue2y14gO4+xPP+ib2EViZy1WC81LY4ng+oRDkH/adjUYDt
 T/bWKPASVx2lB0AvwWzDeTCREx6REcRo4hDRoP4fxPxFa4dZN1GBnmuua60J0oSXEGFaExqiBxL
 QpmAxPr2quijB5A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX0W0F+x06ZT+y
 vQCnfUhyx7rj218YcO/OoLXlEGqa7JkNMBSLFzS2Dvf4F79y2KsgitG8tFQyVM0ctA1m5K+O3d7
 wt4fVouCh5MvnbBKztNPL5Eg3jIHSAA=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2931cb cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Of2u6yHCujnh1AVMifkA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: RmYZ2cD4rIXdygaYQKQi-cVIkYyxy86H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+B7GIF9eY8Eq
 vzNLzWvwC3rtGBSb/Xv/uLP/vJcTPi7AgrExdQoDQD2FCzGSrX35Di39wGq0FxMwzAYd/KVcuOg
 Hhy22KFwf2j7gVVB4VSfNts5a4noUcONrOFoqkoYSF6Wxy+AAVf6XvdGRpPxSdF/ZdW1VVV4Q7e
 Wx/OyLCRDQ3yJIzkH57VX0P921OVHyj8/eaEqzt5R54O9hmTf4NV9m9OCWuHKuCcaiF4mUlnwFk
 e+DOJi/x90ewsfdn8hhKmlvuTEQ+zSS1pODHmepePngE9H6MjHGt+SDFi/Ar2KxB6dhBDumxUX8
 +pUt7K6VSiPlYEraAihDo27Gn1pl/m2zhWPSiJZsf93tMtPUHdolTt2glFla9unBOMYVJ1Clfol
 Vu6pzUDMbml16ghTG7+ZR5XVKaWLyF1LdGzdoaYEiThAHqHCyyfG919i3VeiF4VWBYRyTBYdEtg
 TlmNNwafY3q3V5qT1Hg==
X-Proofpoint-ORIG-GUID: RmYZ2cD4rIXdygaYQKQi-cVIkYyxy86H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
previously present in MSM8998.  There are just a few differences in
hardware, mostly about handling clock reparenting, but more notable the
old binding looked incomplete, thus devices could not be considered
compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
not include it in the new device support.

Document also VDD IO supply, which is providing power to external 5V
elements, like HPD pull ups.  This is not a suuply for internal HDMI
elements, thus it is valid for older variants as well.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 ++++++++++++-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 109 ++++++++++++++++++++-
 2 files changed, 171 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/hdmi.yaml b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
index 02d27ccad024..9042d093469f 100644
--- a/Documentation/devicetree/bindings/display/msm/hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
@@ -20,6 +20,7 @@ properties:
       - qcom,hdmi-tx-8994
       - qcom,hdmi-tx-8996
       - qcom,hdmi-tx-8998
+      - qcom,eliza-hdmi-tx
 
   clocks:
     minItems: 1
@@ -35,10 +36,7 @@ properties:
 
   reg-names:
     minItems: 1
-    items:
-      - const: core_physical
-      - const: qfprom_physical
-      - const: hdcp_physical
+    maxItems: 3
 
   interrupts:
     maxItems: 1
@@ -62,10 +60,21 @@ properties:
   core-vcc-supply:
     description: phandle to VCC supply regulator
 
+  vddio-supply:
+    description: IO (e.g. HPD) supply
+
   hpd-gpios:
     maxItems: 1
     description: hpd pin
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+
   '#sound-dai-cells':
     const: 1
 
@@ -113,6 +122,12 @@ allOf:
             - const: core
             - const: master_iface
             - const: slave_iface
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         core-vcc-supply: false
 
   - if:
@@ -136,6 +151,12 @@ allOf:
             - const: core
             - const: alt_iface
             - const: extp
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         hdmi-mux-supply: false
 
   - if:
@@ -159,6 +180,44 @@ allOf:
             - const: bus
             - const: mnoc
             - const: iface_mmss
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,eliza-hdmi-tx
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 6
+        clock-names:
+          items:
+            - const: iface
+            - const: core
+            - const: extp
+            - const: phy_iface
+            - const: pll
+            - const: pixel_src
+        reg:
+          minItems: 2
+          maxItems: 2
+        reg-names:
+          items:
+            - const: core_physical
+            - const: hdcp_physical
+        hdmi-mux-supply: false
+
+      required:
+        - core-vcc-supply
+        - core-vdda-supply
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
index bd4ba91a171f..df2e8143fc1b 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
@@ -63,13 +63,22 @@ patternProperties:
         contains:
           const: qcom,eliza-dsi-ctrl
 
+  "^hdmi@[0-9a-f]+$":
+    type: object
+    additionalProperties: true
+    properties:
+      compatible:
+        const: qcom,eliza-hdmi-tx
+
   "^phy@[0-9a-f]+$":
     type: object
     additionalProperties: true
     properties:
       compatible:
         contains:
-          const: qcom,eliza-dsi-phy-4nm
+          enum:
+            - qcom,eliza-dsi-phy-4nm
+            - qcom,eliza-hdmi-phy
 
 required:
   - compatible
@@ -79,6 +88,7 @@ unevaluatedProperties: false
 examples:
   - |
     #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
     #include <dt-bindings/clock/qcom,rpmh.h>
     #include <dt-bindings/interconnect/qcom,icc.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
@@ -170,6 +180,14 @@ examples:
                         remote-endpoint = <&mdss_dp0_in>;
                     };
                 };
+
+                port@3 {
+                    reg = <3>;
+
+                    dpu_intf4_out: endpoint {
+                        remote-endpoint = <&mdss_hdmi_in>;
+                    };
+                };
             };
 
             mdp_opp_table: opp-table {
@@ -405,6 +423,95 @@ examples:
             vdds-supply = <&vreg_l2b>;
         };
 
+        hdmi@aea0000 {
+            compatible = "qcom,eliza-hdmi-tx";
+            reg = <0x0aea0000 0x1000>,
+                  <0x0aee0000 0x1000>;
+            reg-names = "core_physical",
+                        "hdcp_physical";
+
+            clocks = <&disp_cc_mdss_hdmi_ahbm_clk>,
+                     <&disp_cc_mdss_hdmi_app_clk>,
+                     <&disp_cc_mdss_hdmi_pclk_clk>,
+                     <&disp_cc_mdss_hdmi_intf_clk>,
+                     <&mdss_hdmi_phy>,
+                     <&disp_cc_mdss_hdmi_pclk_clk_src>;
+            clock-names = "iface",
+                          "core",
+                          "extp",
+                          "phy_iface",
+                          "pll",
+                          "pixel_src";
+
+            interrupts-extended = <&mdss 8>;
+
+            operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+            phys = <&mdss_hdmi_phy>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+            #sound-dai-cells = <1>;
+
+            core-vcc-supply = <&vreg_l2b>;
+            core-vdda-supply = <&vreg_l4b>;
+            vddio-supply = <&hdmi_5p0_reg>;
+
+            mdss_hdmi_opp_table: opp-table {
+                compatible = "operating-points-v2";
+
+                opp-150000000 {
+                    opp-hz = /bits/ 64 <150000000>;
+                    required-opps = <&rpmhpd_opp_low_svs_d1>;
+                };
+
+                opp-300000000 {
+                    opp-hz = /bits/ 64 <300000000>;
+                    required-opps = <&rpmhpd_opp_svs>;
+                };
+
+                opp-600000000 {
+                    opp-hz = /bits/ 64 <600000000>;
+                    required-opps = <&rpmhpd_opp_nom>;
+                };
+            };
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    mdss_hdmi_in: endpoint {
+                        remote-endpoint = <&dpu_intf4_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    mdss_hdmi_out: endpoint {
+                        remote-endpoint = <&hdmi_0_connector_in>;
+                    };
+                };
+            };
+        };
+
+        mdss_hdmi_phy: phy@aea1000 {
+            compatible = "qcom,eliza-hdmi-phy";
+            reg = <0x0aea1000 0x1000>;
+
+            #clock-cells = <0>;
+            clocks = <&disp_cc_mdss_ahb_clk>,
+                     <&tcsr TCSR_HDMI_CLKREF_EN>,
+                     <&bi_tcxo_div2>;
+            clock-names = "iface",
+                          "ref",
+                          "xo";
+
+            #phy-cells = <0>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+        };
+
         displayport-controller@af54000 {
             compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
             reg = <0x0af54000 0x200>,

-- 
2.53.0

