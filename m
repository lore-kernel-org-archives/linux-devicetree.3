Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324432;
	b=UzD0fsZur/jDFQywrl4dIrhlZWCOGMcqMi2UQ3CFnTttk45lN163nADZnxUPM8dNsMJj
	 km6FJ9KfgFq4jxUVYzl/A40qCVxFJ71XQ3ooTqHeW6md0aPG/J3vPDtspBgkCrzqEyojL
	 SHREiBPHomJN7fQLmnduLQ6vSAmaMP9b29wwa3K5DT6VarZ2I3QtFkEsiYiYiVEf3a6WY
	 BCoKIwgOMdowNLWsjmBuhbf8ug3NdkHmFyZsKg/7k0xAbbEOHf/XWcWLuLAh0vQy8SV/8
	 aFWPwNaSfexaBOkzrtVzHKptdoK4KDycg8qTFyGHNgkW94R2Ex4IP/fDAA2FCyznCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=;
	b=jCnbMZ9TmJYMhtYnqLzaWHNMLwQ5LiS+edUSUo0WDw7UjK6FoWNHPcVihdaCAe5eu3rQ
	 RB/fLek2SZOahQCibiWoazDKsb2PbhJnazykNiVHNQOxv+hpWXwq+Oa9+/J+zjuP1F1tm
	 xkEFGm3G4vUmPI+qvzwgBNaxnVHKoGrer1Nwk9pdgi+oCiQQu2T3Eb/0CtLfvHLlNELWD
	 6Ti4faZ0HhhsCWjM2pOPTMYIWkoAgz9riktus+TvJ8EpoXGhIbytKGFQkCY/SEtoVbPbW
	 8oOejDgcssMkM52MQstKCI8LOU4yYUriYCA1Bz73xTM+MjZwftq00zg00IKmsvsX3jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCwktoL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6eDKnSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374FD606A32E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374FD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCwktoL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6eDKnSo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GDSV2932270
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=; b=DCwktoL7bh2aLF1l
	MTriAishjF7xDRzQrpmF4+3F7xqDZhLJ6lhSxImzrqGdPtlgjgLvJlwW8WYKy/Y8
	gJH1UAwqX+D9Jbd5MVHhgcO97sTXky5T7BNq156YVuSCyZo4B4EA40oNDXodUoWG
	KfACVmOvKvpe6bfeMnYy8ZT5w9iCN/Ybk/9UN2NweSWmP6shnOW0pDO87zKMpgdi
	O44211en3qAuC0zZnb8gKhOIqlaB0P4rDMIedMJNqk+9J30y+T057BOtu+v4QPk9
	rK6tOgHPArcRbsIirybUJxkpv6M84YHxJHpq18G/AxcnZKCNTFb0dXLjqQgEOiND
	okLEjw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd5164r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso5671751cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324430; x=1797929230; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=;
        b=Z6eDKnSobwfk1fkNxVALE1MBZ+om1KtBBxHy6vT+W0Q/I5nU/IE0U/wdyij2DHHqYx
         N7KeMeoaleL3I9r8W0iBiRh5FVFGHpG9W8vfMw+b8yF9FMpz5hIsu8/A5yObmEPCCWil
         Z+LrTVvidUhOSYzhVJCqu3gDVZWLW4SR+JGa5mQdYDTaBJOE5HpRMEFxe9cCxkmkViY7
         xAdfCQhnK4CZd1hd41k9i1ubFVhLohnzD/kZNaqsDmdPQ8arldCbBOieiCP2yAVdJy3/
         xJo5IVfD7jktJ63vjlilIDf01fFjJSsJt49IntpQx1fLbnon7YVs5e1DCmw0qhzKXjh2
         XK5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324430; x=1797929230;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2IgoYYAQKFOkC8nS9fIiOWyMt1voncKdz/qnpbpFFi8=;
        b=eaW4cEBMpzW41yDhWIVUN2VL1QH3TxJMXUWYxjJEg8oPXmOQDpD1WFocBwzh0M0ZIT
         rGPZlnbCKn6sAl+mOS/ESZcbgLLk4zFzrnLcc7HZCh+HLuJDwMH9uk8LOyz4k3VGEvW3
         ucfSqjbDcjbTcB2QRM/vhJ4NEHw6hXuSC1Au7Zh5CtE9KXoPgQUz3bxwKyhYaiUKoFXL
         A5exrTdfwqf2DgjRiGBtq6iQo3YlDv7fHlj35sCq7+AyRG2e4Bp3P9R5tNqo7Xli+Wvx
         DbWym2YphPLQn7GvOPoBm6MZCKHBEYEFjuTOnZhSYrFqItBduZywvWLMG3QYORc3GLRN
         sRvQ==
X-Forwarded-Encrypted: i=1; AL+hErGsX189Ky83HDiqhUIaJjiebH+Coh1U4SEHCy9W580sOI1jBMP8cTlh94l0M1pefeMXTHtqQiJdandU@vger.kernel.org
X-Gm-Message-State: APuU4Z9OfoZ0j4vQlV4xoMZ2LS5t9ChTs6aaY+9F56XttPdao+SKXhUB
	lwgoc1jqWzs7Qq8HeKqRUFYxHMWAfQN/7s/5rQ3uC5k3t7D4E0B7Q3kUQFj3/8Rkw4aJX19SuvY
	efBag7nd7DuGz7q+x62F2BspoUVX50ORFrU3+rrRud1edfqN9ZBZ/331sBIUOsaiO
X-Gm-Gg: AZFdTZdOlG1kUNuxohA9JKXVR7nSZqJU3Jx0LkfVQM9Zz/eSaT4+lnRBzfKHEeveJPh
	MH+raEQSA+6gSy5Ff+Je9duEkQm+JzTNnsd5Rg8ROVSLdYF8ZnZHfgk+IdJ9DacO/uRwhldGcL+
	SI67qjmUVa4pALecRNsUNO3kUDJ6u4sM/1/EIBTwRTJgxt2QYDCjNfm2i7FSCzH+xfKgObkXrmx
	tRRwLsyCEbUNTLDN643HXqARFixDdOj3crK04YMuicFmFbM0vFTA3J+Gpy7NjU6HbrOZxnLgo8O
	g+EX9VRdy2iPe9+a+Ph/rpJCo/8ZKCkDBZKUvx53UCBWWNa9pxRSLIoMX5JIaFiXLu08RZaAXQn
	4eyNrXpp5D16GzMVNeJz2aQm6u38y4fBAq5MS9c7VKtFZ5NhZflKVPfPfoeL1bpdBttXRXvcHiU
	G9+n9mOB2K9F61Yi6u9lr9oIE5AjXoNsltsgwBO34f6TlTzoary9XHwlyZ3j3jEKHHWgLWjZlWq
	w==
X-Received: by 2002:ac8:5a52:0:b0:55e:da8e:db64 with SMTP id d75a77b69052e-55eda8edc4bmr133072531cf.44.1797324430312;
        Tue, 15 Dec 2026 00:47:10 -0800 (PST)
X-Received: by 2002:ac8:5a52:0:b0:55e:da8e:db64 with SMTP id d75a77b69052e-55eda8edc4bmr133072111cf.44.1797324429643;
        Tue, 15 Dec 2026 00:47:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:46:59 +0100
Subject: [PATCH 1/2] dt-bindings: clock: qcom: rename the Seca TCSR clock
 controller compatible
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
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-1-a2106e51f378@oss.qualcomm.com>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2002;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eKlvDhiTZLMdMT0z1CkU6SN/cLlgS6fyrnOAzJ4e+44=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6JS/poECHMKg2hlE0cIVAYWmAFIkAS7kHat
 BHzVaFa7saJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+iQAKCRAFnS7L/zaE
 w229EACdAUVQ7yk0QDcel9GVXv3dCEZGdvffx7FDzvrGvS7D5I3mS7VTmt8t7NwKryqjZ9c+bhR
 RAu9Sqw+zdUOhBX5gLan9fKKlV/wfEaljwqv8bsR6qnPhclx5cMFUrGgo30QyoIekOnzy0KFa7G
 G+fwjBuaHvRuLQ2KqTG5yLxdpD9Vw9XVsfaJdCGRIRIOKwo0lRED1Rj29JX7hcrEuKTnejQWbJw
 KLmGf5yzZ2/W1IoGBR3NB1puHhGA9y+/Kj2ssT0qd7XxNs26FceFPg86mrpx/ipEv/NI4iw6+wE
 Vs9K9AkiCXh4C0zrchCgGVz3JZNWhdNNXdNKD7zR86QnC5Gm8GUbkeoK+LVOpaesAP2YB8cPyya
 BQuzNX8JFkIhLmo6G0/WqB6vFUgldZD/eKbbok4rlZXGRukR94rUeJwjLvJ8i30fg7e/5b6XNK6
 jBM3YSLBUFOGQG06niD455xDbotYkK1UufdNe5/XcyzSUIF7durO7l1KFPVzkN8MzvixKZ/D+nn
 1LFwXWPf27H8T3Vfhwy7aoDNh5rlZhuFyEQEvqf2t0upp/P551CVCUYamZJIIYZhIdJ9YtmQscX
 cZRzN34mCKTz59tzf7cSTWpCctAfPGcVEZ72ZR39l2CrklILEGWI1W0uU+ZV19tNSelPXqp8rg+
 V1Z8QdGz8iPD2eA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20fe8e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=OnZqSJwk0XpSFAYPfr8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX7FHE95VtTH52
 SlyBuoWgzfsP03RT6pqdfMGdkBXAmQO0vICL4qubQXZwbTuC57AtbZRrpUKSi5xgxjfa+kRiiym
 W88auPSVhwTiEI9sKyCyEvWUvLfI0PUU8+cl/Sf089iZCdlMGQAXmw1kjE/kRkJlT2lMe26oXIF
 l5we7wJC0qMB4y0SwDhMbYtrxVAohY5S5RE8S89O2K2RsK35vV/dsKK21QS623/k6I+A4oX+P2d
 MGkxaG+SszvyycwwNuP5/cXkTsv1/ktYdx6fRDpP+hJtRBoyyrEJxpKYaE1lLQ17mcavjDAkluT
 9kyHO1Uu5rY4lrkmzk8UBpnpYFmAFdw98A4CVE9SAdL4tcgo+IwFZIONQ2IlkBX7BreZf2+WtgU
 r0wAVR+7uWrIUiwDOff1n4SW16az32GuRG78yPR7SBI7FLmNZv+nDlnRKLkgAZQALwwb5P3tSwk
 0f1xJ8bw3R24+yuauxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX+fv4l0Cqj+uR
 EfeA4ouVoImr/IpKbAhEITxkuVpSDgehfZCoYwDVc/2L3jbC9lnCguB2D1pY++oFTo4xwJ4Xb5P
 b2MsvK6+e2cIk5k/KKicv0g0fX/4vkQ=
X-Proofpoint-ORIG-GUID: ZaNzXgJ7No0BPL8kuXo-1tbdHcoH5Hnv
X-Proofpoint-GUID: ZaNzXgJ7No0BPL8kuXo-1tbdHcoH5Hnv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

The Seca TCSR clock controller uses the qcom,seca-tcsr compatible, which
on the cousin platform Nord, names the TCSR register block represented
as a syscon. Seca also has that syscon register range.

Rename it to qcom,seca-tcsrcc, the same as qcom,nord-tcsrcc. It has not
been released yet so there are no users to break.

Fixes: 2606a05944a6 ("dt-bindings: clock: qcom: document the Seca TCSR Clock Controller")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
similarity index 90%
rename from Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
rename to Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
index c1ba7827cb83c26fb99a3905c287426cba30a4af..55d3db131bee7acc030fa68343862d1ac599b98b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsrcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
@@ -17,7 +17,7 @@ description: |
 
 properties:
   compatible:
-    const: qcom,seca-tcsr
+    const: qcom,seca-tcsrcc
 
   reg:
     maxItems: 1
@@ -51,7 +51,7 @@ examples:
     #include <dt-bindings/clock/qcom,rpmh.h>
 
     clock-controller@f1d7000 {
-      compatible = "qcom,seca-tcsr";
+      compatible = "qcom,seca-tcsrcc";
       reg = <0xf1d7000 0xf00c>;
       clocks = <&rpmhcc RPMH_CXO_CLK>;
       #clock-cells = <1>;

-- 
2.47.3

