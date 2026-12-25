Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211793;
	b=4yheKtLEYNRiISHPGyizT4BaAFM4czDUUuXKmydIDEpz9Dtq9EXPEgVsxjXMGLNmNxd2
	 1GMfa5GFKN8R+khv4/cYEPwFkawCidw6xTBtnolRnAzUJcGMiu3N7ybCOVeDHMWeIjWBo
	 N5ZG43yw3x4HOCIS0Bm8R7OEZoB1MXXdcVorN9jWDgF3OAORi6oiyfj895Qjxl7TvN6bN
	 Icyxp1h5fN0xYH7yFJuPkHdFyGfKPNQl8Rnab0fD7GuRyWQwGdZDsCKT2XtbJ52q40YGH
	 Wjs50gCAJgkRWtjtLD2dTWNkHL9dCDZvM0SkvzuEN6fcqZBsR0TQGFleLpl9/lknBLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
	b=bhgm3bU7gICtCZW1M1IY3VQD4r982ZRhwkB1xfQ0EwyItcNwElWEehpl97OrIArELkcU
	 V5+SbfgcZ1no5ukRYFKtPPnrmFDPdogLO+w1/EJ1TsvhtUgBqtfJCq327r2XoL4fH6B9P
	 hlftCN8PvUxN0kk3fYxjIhkpteg6zEDpm2T+FHMe6J3encJQCxbbUEJT6TYhJ04qYtIcs
	 hWzmcbQkGsIj5RmvsXBlPctTHkVZlgpaRqIQ1wgWnqWFzZ9nG/uPyHGnzv6NUo5C0NZNP
	 wulrKeDd5BpygAv+GwyqN9PV1HB5l6dL9UJ+AYnKkSakXK8IvrF/hKqKYmLrj7sHXYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="G3/e7oh+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F6E606A320
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F6E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G3/e7oh+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB4pn495653
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=; b=iyVhf909Kvo2LsfE
	NwIG8NNSfyGN5+fqsMiR0r4R78QGpAgKd9Kd9Byua10EFEui9eQKwe7emMBdI8lE
	IoICBMBbKBRizbkt+IW+Zodelmt3iOP2ZmTIwkmxAL2vMfQCojLouRM/owgTbIzS
	lVDPey5py6ubPdEbLQ9hpjRBWNRTtXm5M+ZXb2nAwpfN06jUnRvkXICcadXOBPV6
	98CXz7IjNyNa91taSsUyVk51QRujHDar4BBLcwIUXYx5YpV1JAnzjNLy9YjC0S7K
	IJxRFYR0UXrpK6ZXfDoz6S9XPx8vUkNHxbi5g/l4mRNdfiVNrns8Qe3IfBYJ2ZVQ
	DjO+uQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86bacxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so6198202eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211792; x=1798816592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=G3/e7oh+xI5lI+VX7IR2cI77Z6QngHq5JluSuo8SU8WExSCJU7YAgP+isGF64ccU4i
         Mf50xweWga9BGZ2p10YdLVNXJ0/+YDpKFNnufPNsDmNhAoUKAQF3IuDs+Mm3iDOCI/kx
         Syd0hYvPgMbRUNaSSmUUrNVwkzijANcgyzMcdvZGhXMOFJ0deX8bJ3ikIrR3//tFBBK7
         S7uUPYsN1OQbmXey6WD3GtVYdIPubM/B26FHfU5yiiuAHQcg9Q9eRuw/8xTFIq9p7UE+
         V5FGJr2YHMNLc3lAlepGVK8vsbM/SJA/GTFPgraLl1olHNciNfjolkRl8NYvgPKKpFRX
         2A7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211792; x=1798816592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=bUpyOfeZ9MgrfcS/4nxTwHvFn97J9V+RNvAWtSlm8MK6mROeK1EVS39fuQKhVuWyqk
         60TvLsfbFa8/Oi+dC2UcG8fbLfzO5w0KT/YN20X2CohyJnlYTFShq/dMyAh9mRCQtRzv
         ReLxDEidELd/pc/tx6PAs1uQnWzck8jqrNoFNDde/4OLwvkICjjzrR385Ea72rTJqE7e
         JhK1IeQLety1FaPZE+bc7tyoCbMOc230KD8880uHHMQ4iJiKGW03IJN8cfpBRqYabQjJ
         HouYWaZLElurAq/7ZGR6dGSPUB18jyme49/lvWYciWHuGt04fCWQtuylFIsFsGN53Sjq
         LXpw==
X-Forwarded-Encrypted: i=1; AL+hErFgfVJF5CwB12hweE1uIZ7Q+Sta9SQADsYH3Kgjzfqbieubqybkbm576apxhUuVTxD7DeyX2Uf/IXWV@vger.kernel.org
X-Gm-Message-State: AB4q+uG749QvjsyhAzUC7vjKMOxZA/4j5bFOqzCP7LhzS8bjipYSfn6T
	jN7lnvfnUQV25c5VsBxREyCBZd7pa6DhSjU7hjdSPbW5xwvekGdChkyE5GEdsBOE2pns5PiK4tG
	YsRbd3ZfwAWQm+hkNhN8tzUsf829IjHXMoUMtdg5eQ/7r6CU0U7/pmEhnah9K8Jya
X-Gm-Gg: AZFdTZenxqtspkld82yQiJRCVSVoo9btBAhPahz9kpB9mxzj1EWpC3TasEEE9oFx2nW
	8fnWvZvYQEliiqJWgJ2rbLBRjwi+nMF7OxC0J99vN84GvFiuW+Qh5big2e4MAWzeS5x4K+oC2ft
	egEZak3Qals66YRb7YSfwfht33hRM9cp7JHJBCRZOK6SnQND94K4iCek1ZqM8QQCtbPck4jPVhU
	ELAh7XL4U+qEhJzeTe/m7goCDHu/YT/cAaAefSKkn3rU8mVDWECPPtRh+nVBQ/Xf2JLTKnZ7zU0
	mFaUzfyhWo+NT1RzFZj7yxAyDYAArpK03nD9B4xHI+S0ZY4sgjG4ISJ3gdr/tJtAYmLFUg1T6SE
	7wiyZDcBBTkcF0U0gWIqri8OPeN154OIi4/DBjKAsvO37srYXM10litAoocVjHIVMuydufeP4nl
	or0wbx4QFEDzMgnyc=
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271898eec.25.1798211791495;
        Fri, 25 Dec 2026 07:16:31 -0800 (PST)
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271861eec.25.1798211790977;
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:16:20 +0800
Subject: [PATCH v6 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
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
Message-Id: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=1988;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=oXZvcFiNe3gkuXzMeiuTzQHtRQqgBCRMg8Js8qneHME=;
 b=gqZyeszBML8mYjhu1+B8b71UKSMAdxw7wPrewiwUlA4+wjSWKKp/mT437Pp3c2XMt//btbwMB
 AyrORTW3FsWDrmijCL34rfIBCR7x3KNEmANrxsHzc/BHS+UVWZ7n5Ky
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX5nOb6YLha9hZ
 7jMCiusKB0IOzYTDwfLZ+jleEIoGiDYJUkiVrmVGjj0Nw6YEh9wrb5AxxA1YGzSeDxNrZYocG93
 c0SbMdCVMWvNa5kR42ijKv7TNqkerkc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX5YBf0gIaYCaY
 VmXfIsnZeIMpR3CuuKv1SFpGUnTkDcSLJqoYXHIBttEiRO6nUmQgA1HcchvY4+JUhkNtorRl1Gl
 QCdQ+S15jTfxGgz1BHIIIDRg1+SVjzD9jXSzb0qoaJIokMKD0bXToMQ3j+6F52DgYcz1mp6BaUK
 9kmYlaTGoYPBc3fClSA5G3HNkxCKmhcScMgVehSqVsN3p7fOCYBOkesumCjkKL0nc4bAR4fsXu4
 33LgFBa37oJUzABnykWzNR2HjdgCR5EqD3xJucl3pOG90UYhbYMtB+vUu1YStwOnZnpU16mojlL
 1iaUVVmHF6Mw7uODg+9qim73oM1EzhpTiM+4n1qcJXDqry/JXbUU6spGEyaWRWVVLtDKBvWRLMf
 76W7mcojk6UFWJbhi6oX9Y3bv7uKqwUyLb6MEsIhWBT8nM4WDQYyZwArJEH807ImBingxkVvseI
 XHr12RKjn4yJmINJBxQ==
X-Proofpoint-ORIG-GUID: _AbyEfzqHdJBeqOJBi8INwHmIluY-5tT
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e88d0 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: _AbyEfzqHdJBeqOJBi8INwHmIluY-5tT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..c301afa7f0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,41 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. The module draws power from the M.2 Key-E connector
+  and contains all necessary voltage regulators on-board, requiring no
+  regulator supplies or enable GPIOs in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+        };
+    };

-- 
2.43.0

