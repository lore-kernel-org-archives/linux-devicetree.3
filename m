Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481044;
	b=ifabSKk4vH2WZ0VYdbLtuGhjLuxrEKh/NboPZLsmI3J3UHdrZ6A0dKBDog1yoVhYepNT
	 R10W1596hk7P05mlGMMJmsEqxEwOucogl7fiDbVvvAlin5fopl3zomoEMZ8Lu+LUo3hA4
	 8sCfyTI0f8ki8XN62gOvVlnSkehkEU974BZJ/hfuWj53LzfVZWMVK7JJv6zKuZiP8xk3o
	 lgsvmW2x2YQ1a4zp72vjEdF7OLb3JjhT3NQ7qjoFOOlfo05utGe2UhPgzRkqcgFj33TIh
	 N0xIWYWvisgjgoy7j6V7DHhs7L/sEgqVCIYkoIJe8JU61Q5ND2RdKXsG7HdvP1go1yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
	b=vw42Js/+yN89jb7KkYFbqgHEBH2H4sX1yOV1MnpfCQ1M2YEV+IS2libCBmjXnQ7PCoP6
	 hiUqfO32QI2f/Fc2qWH/giTIfCQ5QsMgSNTBBIFUxNFoqgpgV9ji6N9GWTMxBbsRxO5bx
	 X8ZSwt2moRM+oh3j/ERYGvfJyN4MD3wL/Vr7qNC7+8R3P1vGGdzbqlknl0Wr2ICq8NkGF
	 6JBPhcIiYC1Hn7Sp+hTx6R1jfaHD6BThhw+GMt8zc0Lq0Db4UrjHGGbAIE+kIH7iUki3H
	 45OqXwAZc55pi8JMIFTf0gTgfK6AN5oy6kokb0ZpKE/YzSXT57OQ4dO2PsEI+WVkjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Xs14S/mg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDVVqhYD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36951606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36951606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xs14S/mg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDVVqhYD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFwUfX1644344
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wK0Q1/F/hu+KLwGRvjO3vK
	cujFf9bxdH0yoVzWU/Lx8=; b=Xs14S/mgPberXZP2W9A/dhfK4/nrnlYz5gqt+4
	cQZgEjosbiKc3pxgEmz9/N+8x11COQq3uAV7UOvtradNPKRYGorFJHfO5792Ch8E
	NTgwamUCYFa3uBzbfOo+zyxn5o7BKInGPO0d43eY0Z/PbpWkftzY4XSUq4DIG8ng
	g7vBhFxtbLgxu1THZkMV+iEpEWUtDjFWPFgc5QiCYOYmrdA/OUdRGjR9EFyvN/HD
	UwFzO9Lo3+AVdDwtXLQtfLD9CXdU9gtf4gJQbeZYqkJytVzfpIldWajPxj6sMsE6
	JZs9oo4RDdpyVGbz40iuK+UmGXzSNQpqZBlCCxqV/MAut8Hw==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvq8c06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:04:03 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-733f258a225so3202989eaf.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798481042; x=1799085842; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
        b=GDVVqhYDiVpL0PwP3+VTDQx7zuj+Y88JxMxpn1wVq4EfP2KSbEN7JJ7+5s4lj/6Gzh
         Re30pVLr1bYjSI4xoHPC2+iWdD3bJ9F0JNK2Acup6qoBdrzU7yn35Z0JwnimspdXtzKZ
         CU0LmG0VwnvyiiEeHzNjBhwEVfOUlR8F6S7bvC7GQspk0BiibQGbRijattrnJYBgMgA8
         TPYXLOUrKSZlinbtbp6XE2L9Ax12Zn3JIQ/QwvwmLd5PPN/4P9tjKc+IcmFW8IlK5cst
         c71eRHXciDhvVqKbYBYPZb06X7T/89wDwhQiCN7hNflDmqKjYBccKb0MMlCUIuLkRK12
         x/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798481042; x=1799085842;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wK0Q1/F/hu+KLwGRvjO3vKcujFf9bxdH0yoVzWU/Lx8=;
        b=0gBUY6qXoSwGGdUJhOBiys/ILccCwJOPIMhADHC5t//ZMRfu50LE5/LACoRjI+ri3P
         S7SzX76/m6MeBiN80lfCWzLXMQLaztersKshMQudgzOco8pmO6XGvIIVQXs7PCJ7iCOL
         +4CpRqhNMRtFoCChMu0qeh4kQwvPUHV4nuIWrHJTdYRcKiIKqZhICvyaF2kofN1GkVW1
         C8EM4p0FB96pPKGTNZHR0A57neEi7KJTFOlEGeIb3UfQNrrf4YCSwPRs+Y/pm8YQ3eBh
         NfrPZ3OPOmxG+zhkny0p98Pf09vJAiHrvWN8jnq1fcq+qTTIt9UyOv04HjB/RIsjwYVw
         pPkg==
X-Forwarded-Encrypted: i=1; AL+hErHOR7X9EVmrSiW6HEQug+G3V1fmi8YzrMHXnFU9DL5HGX6+D5NL9KH7qwQXSwmHOUGDj9CUHE6CxqNH@vger.kernel.org
X-Gm-Message-State: AB4q+uFqYGpwGqbKoGIMzv37Qy32pjJd+WHSdPV0LxAmNU2WM3TOVLst
	oPv7NaiytLBVv1/eoc+IM6R7e4vTvSrYXCDIYuhXQUif3zb+FBOiTUSO6GyDXz4s5/JEdcvxZDT
	9l06fSzAH3msBf44zNpbWbTkvRujJJi9aThu2u3mFzCfDHpi7vM6JO2uzh9kDUkoX
X-Gm-Gg: AZFdTZcj4OjS52B7eSHxp5gotGDADqWEPlPqcstJaBp/ZRhvIF0Zm/hxpUC/43u9fpt
	wwWqWg7VQcWmXsIGOkXFk2tBwPA1Ivxpns5hOzOwcYowWtrGMejyy/b5A8y/Bt289R8lBzh6xxu
	C4yMkXSpIKMngddlxwW7HVPUWZKVoP7rZsTpfQXG3V+1iNH7AW34shpVuq83oSFYQi00kruOERk
	JFW0bn8xfeM0fX7ez5Eh8fT1AQEADJaZpgvjtaH36wwZX7tNf4WlX69FFMWeNlZsjK0yKT0KwHe
	dEolKRXo0TcvIm0l/aSfYsHy9kOK4AWrghhkx9Lrn7UYGtIs5HgnqL65l2U9jwoCBMKJ5QjAKOP
	xisG1RCfqlUnH/X/LU78KksAxIMauoIEz0I/USv9qaxQxn4tP3rmZoim6fKLlnEldW6sN/t9STU
	ZazgJU
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id 006d021491bc7-73ac5dd3fbfmr14334203eaf.41.1798481042481;
        Mon, 28 Dec 2026 10:04:02 -0800 (PST)
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id 006d021491bc7-73ac5dd3fbfmr14334168eaf.41.1798481041844;
        Mon, 28 Dec 2026 10:04:01 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73533a37552sm18005575eaf.0.2026.12.28.10.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:04:01 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 12:03:52 -0600
Subject: [PATCH] dt-bindings: usb: qcom,dwc3: Document legacy extcon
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
Message-Id: <20261228-db820c-extcon-v1-1-6eefed91c2d3@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVhSFOuIhZMB2NR0iIScXfF8
 i3+vyCwFw5QJxd4PiTI4iLyNAGaOjeyEhsNmKHOEY2yvcGMFJ8bLU7pShs7EGJZIMRm9TzI+f2
 a9nfY+5lpeydw3w+C1D1GcQAAAA==
X-Change-ID: 20261228-db820c-extcon-6968dfc22432
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1936;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=+WnGqV2wRexZDA5gtEVNHYNu/G1QkuOrazcl3xwODjU=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrMqSRtQK1u4ML4DUBJ1gThY/oxOuCnQgOYbEUI
 7d4lN10HcSJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCazKkkRUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcXOVhAAnE4l1H/Y1q7cEQfnq7ELzbFOt9IAsuu0bwyA5E7
 UMIGVA+cntwnba6SLXeIF9mGbynzq9dZ/eEgWwOH7q3oa1C8P/QgKcTIT5UijLXp5anchfcwhlj
 qQpnZYkkn+lyokUf4YoNIBqFY00gaAPTIkDmPIf8VSu3zwD+AV0kARQ9auFxmwgSiVoAUPFGTex
 jYd5KtOb4xtxnJ2gFas5bN+Z8k9tWHgbVaR/Wnn89+7iE7F9jaDBMRnZtjnYE8iq70RPl18f0dr
 +dXRhgVXfTEI16fntQHCeTqxBza8jDmUkZrX25zzH64k/JA4xYexcU4S07/LF5aXGeFKAe8son3
 EYfjS236tceWkWemgK/QvPZAn7hHqUQT3ZzUuoy+PJHKqCW45iXq/SfK1Hf/35zus303cnGzLz9
 9VDM9cp57fHUHQOC0jJ8RBvxHvFrciQCi411Qgn6N1BaMX8kdKq39Gq57NYiLNUarC44KLxMS4p
 8MpOnJMt3HuJcurIS6HNIW19QMy+7bTVnlSAStGOy9y3WxliP7Cm3/+JBJvjDSlmdWqou6L7cKJ
 pM+WqDm/3LY2L0tBMe3bO9yxwUdowbl+9rJBDsSLuR19JPlXM/DGKzqXEldw+vsH3nVDxOnkgMh
 Z+NIF/fM0rlIuhVRXmEsJ9AGfn/qx1YlmnbQRhD+m0uo=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfXzRnefp04N3ja
 37F/by3ZwiA6480Ip5Z8XuaDsXciZLtTsVRPB8RiqvFLfmauRM3legJ1ZD1moLK0QHKkngjfR/4
 Y9ZIP5sZt4Ru/iXwYBeI+BwpZYxCr8nKVYpT9xxAfd7QYk6ra6WVuW0xkiKOHwvAd2EtOy5E1h5
 Q1sCSvtYjU5EeNTqsPqfO6KAdWyeWP62IPe1qcdMkkfNNnT1WDmKfLzYAytRHZE1vPb2OMdBs9q
 RmWifofltVF2I+RsZEd61zePe5dzBTIOb34gTveLffw0Ngt2awKKlpYA8q3ulbxgnVQf6wGmTXs
 A6+nlr0pDp5zGK+2msFMpKpIUpAnh58UfALPm6K0/daha4PdU/SDbfvX85znl1mAvnIsw4nqFLE
 Xc51Xc5WtTf/cSDzTBFj6MTyWD+Jw+RQrj818qrf1lY85Pf81pugweiCLyJ/Vb9HYkyX6ySj9bv
 JXajIE7S3bNt/5hcKDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX6C5YrUhTI1yb
 M72TljF6BmBZ61WuwJxxpWln22EmOVxc8tBJUhYrZWfO2JMOZiFMPSZ64irFWfsQSVLJ7mlIQIA
 uwwMcPE53+3FUE/qsnLwze6b/DFo/dE=
X-Proofpoint-ORIG-GUID: Gmb5Qj0YLVJlg2CDwkOP18XgVTJnex0g
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b32a493 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=0BEgQ9FeCIQ-BEj06JwA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-GUID: Gmb5Qj0YLVJlg2CDwkOP18XgVTJnex0g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280070

dt-validate rejects `extcon` in the Qualcomm DWC3 wrapper nodes on a
variety of Qualcomm MSM8996-based boards, including the DragonBoard
820c. The legacy glue driver uses the glue's connector's USB and
USB-HOST cable states to update the QSCRATCH VBUS override, so removing
the phandles or relying on the child's extcon would alter runtime
behavior.

Longer term these nodes should be migrated to "qcom,snps-dwc3", but
backwards compatibility would need to be maintained (at least for some
time). Describe the existing one- or two-phandle property in the legacy
wrapper binding and mark it deprecated.

Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,dwc3.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
index 90daee616880..a9152926891c 100644
--- a/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,dwc3.yaml
@@ -144,6 +144,19 @@ properties:
     minItems: 2
     maxItems: 18
 
+  extcon:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    deprecated: true
+    description:
+      External connectors supplying cable states for the wrapper's VBUS
+      override. If only one phandle is specified, it supplies both states.
+    minItems: 1
+    items:
+      - description: Extcon device supplying USB (peripheral) cable events
+        maxItems: 1
+      - description: Extcon device supplying USB-HOST cable events
+        maxItems: 1
+
   qcom,select-utmi-as-pipe-clk:
     description:
       If present, disable USB3 pipe_clk requirement.

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261228-db820c-extcon-6968dfc22432

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

