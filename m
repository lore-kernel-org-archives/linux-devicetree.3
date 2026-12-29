Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539334;
	b=vxOXY0SszXs3ihCVWeqy0Gak+zHdfwGVNG/zz29+qk27f8CHD9PdUs+SCENT95AXZTZM
	 CbNxUWdfema23tbAAcKepIFpbMuftvW9htx4JmkjX2hVUB78Ez0NeWb3+seDILYxwk0mi
	 xAwG2ijvgUck/jrSLfq2yzgmqMyT+jDOWlCntS3UdS0ZA6qSbj2N/qOCpFTKD5YXb/e3T
	 uPniIf/rXM2PhnLAMmNg4gViaU2KG6fkN1u01c2TIJMfJcRr0kPp7x0LX9y9/qqSs+qJm
	 SUHg1RGZTwjxpoyHvDa68Pjbl2LgZIQRILrGhpqlBss+RrinFFc3fDkZ7MFJLF4t0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
	b=4Dv/xV07UmQZyMYj1sTl9jSYpp4yYSAgnjPj1iG6fZ6weBmXElf4b52vkIo8fbEWQd7i
	 GhzMXM985dUYIsZ7uBsmdvBSckpm3LUY0TPbu+OmTFlDbCf48AMZ6Qu8Pf3XBXGjQSeJ9
	 E+wdzALJZhyQtcdaCXKrSJwJUHvRMuicZY+uu1N9MTzkRhJKhgo+CDvHE+ki+RQU6CIT4
	 R5scLTgZS58Pd1CnjpGwx9Lqpx8a84ew3glS0U+HJzXEy9RTxu/dkM/ybUUZ8w4s20CKP
	 GuW1CLY0SM/NbbxvwrC0L7E2bh/6+ywr0F4CTY0gFtH/1DjMurdDZaR6oObX7b01pbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L14M+zY9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zvdztr7m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D48606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L14M+zY9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zvdztr7m
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kQkR3492355
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=; b=L14M+zY9MJWH7TKT
	o0q9PSUE1SL8+lKBXv2wFTb4tD8V1QAECI9LC9oeSOnfSb1vAX2NtI7xWPclSOYs
	uFh43KFvBPdiPMYA89rddCqx0DNonyrJemBQWPjpidq21fg4Qvy3KAt/ZMmU0dZc
	4s7GDWrE9PKfjLUKtCnwGzPBfLXqfdX4JY6e/qIUTgi9khTPrmahj7DplVOqiRME
	XIAWEDZ/fAv+tCcviZr7yA6Fx3AdlNzZzOR68SUog76uD8SezTA9oleBqLgd4OEL
	1NjstlKystL6HgIFdRjdBtMlvIZddvOBNxXY3Z7KuSRYGh0bxQneBs2Onpmk0Mf/
	o03Ysw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justray27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7b17fa68bso58117155ad.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539332; x=1799144132; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
        b=Zvdztr7mynm5IdzfkWCUWPXKTlBIRWMo+VtkrxiwQ8CJhF5kXVNHBZsTWiZh3PvpBB
         MAcFU9O0Z39xJKNoEfBCDBVK/+trdiBAVF4UJSmyMOgwBjcH6JVSTWuvd24qQy4v4HCO
         KK5dGxkNnxJSYL7/pxBmVdrqaKRR57CUXjTOpYgqkLl4L7IaSUUnFVONHl0lW2xj585e
         KDWMN7wgYzXnbjfZwV3nJquq/PwU6oBcCek4U/x5V6GtFfnZCm+iOyo93ogNYwFRh+TR
         E4+Ie1ai0kApswFcpAOaq1QbmeirbhGgH+BrNKWG3eGnG6tL17zD75lUH50I5DLBZtPO
         auEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539332; x=1799144132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
        b=nFWa6EMiWroRspxl7X31z6lfG7gR7S4BPChnzFsaUE3J3Zu8+9QsZpNvrCp7Se6f5H
         72eh6ZmY+aGrKUwWFyeGkeOtYEYQDdhdigIfYWscGpSgqTT2eMiZgsX0+VtwdUJ1AmjQ
         3SBwHc1dfY1Wo/UwXiaF65ADI4gJt/X2HOm6ojYKpH/P05wc6/LBFDYwm5c9ZfmS1k6E
         56Z2xaeXA05MFT0iDyOYc9Xc6/0/0UdmN5jaLJaLksB6RX/ItUuceTLUX18ZqE85CDzI
         1yMDZ0zMAP7X/tOVy+JkKT6oAFv5uS78w4zt+ZwKnCeJ2QRABs/7PBcyjUPaIH+5tGlf
         V8oA==
X-Forwarded-Encrypted: i=1; AL+hErFmkIvqe9MTnmo6wBkV2tms3AAGf1fAzfuB/yuSUFfVcN764NMyXJ77mj5u1JxUiOr908zhASnv5mBF@vger.kernel.org
X-Gm-Message-State: AB4q+uGFAuRU6302y52WaDN3nmrfBgQxGqpVw5IBklkQ/ZIgDwy6vOys
	6x55R4jNLP6MhyCXg3VeBhls2F6R2slhpbMvLAy2vnZXYV5J6abTKUKRHcaSQApD1dQt7lT36wB
	H6vw0At7s1fp3mVNkXJ4b0bX9ZmJa+cyZN/BsoRYEp1kLR3aPs6MNK5n+CXpKtSg=
X-Gm-Gg: AZFdTZe0kHRqUCayvLGg/ud/y1IIj+b1x/Dtps1oo5ohFr0p/cNNeL4f6ilgPlBZ4zE
	k8gw3k/okTyPKaPXwFsj1ab78GFO9ni8eKqMFzNonKRsuiUc8uapBcINDI02DzrwJWdHRg04O7r
	BLgINeECBNK9AwalTpW0MZk7O8yZ4ocvWQ3fH7kJ8mw/Ipt6hKRfVeBWk1bIedQaecOwXIpXFV8
	r0aq5WWouHUdSajTSPP4CxRGM2g4juOQ0aLV8wbk5uim2yPZG8X2doQxnbfaqLkKo+zDtbNq1rJ
	NfKuUaVInrM5wbq64u6WrXIUKMP7fRsbszKWYyOh3HDUAv5hv7MpUGJqPILcu0Y9rdf2phEgyoO
	V7ZUZOz0hsbHLVMrRuAUfIHOH/NOjzWRkw0v5oOPq3yxDaegNlayTOwyyGRs++Uf1GynDey0n+U
	vpRYvzzZLL18ZZVg==
X-Received: by 2002:a17:902:e54d:b0:2f5:5da4:1160 with SMTP id d9443c01a7336-2f77236153fmr216576245ad.45.1798539332300;
        Tue, 29 Dec 2026 02:15:32 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f5:5da4:1160 with SMTP id d9443c01a7336-2f77236153fmr216576095ad.45.1798539331890;
        Tue, 29 Dec 2026 02:15:31 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm206219065ad.73.2026.12.29.02.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:15:31 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:45:20 +0530
Subject: [PATCH v2 1/2] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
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
Message-Id: <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539321; l=1035;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=H2jIMH1TCrBGtwB7CmFbeYnfm9Sh2qq3ByJJqb4n2jw=;
 b=gFbKV/747i+sIMmmzw00ANZiWfOt+ucPdTzClwFLmSm9OFK+w/ipfUgEsp6eUMcVscfpwGbWG
 fLW7r5PtLdaDDA7WqnbhIjvz/J8RqOjhukxenjdeHNHM882zmYLc3cL
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfXzQFcarcAZvNX
 eUXuo85mBlRqeENJ/7fvJ6/vwGHws5bMWH4hyjcvGK7Ha/Ru3nwUpRrTuhmccKF0vmczLF+pnlz
 oqlYY1Un2aBkTlZbRbF/FEBtJFBv6c0=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b338845 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ruQUYFbh4qxG2HThlo0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: y45TPGHogOr2H_mtljgId3GxFe7MKsgW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX150fPKQ6mfic
 pGUC3RG8WYUwLdiVibVWmXLYLk4V9QriW/hn7vdbNaTbnLEMgmtrCPTiLplTvEQjNho8TgCN94r
 ZZ+WMxWiGyYW21zqtRcJSKCCczeQpbKgiPT3LzJbUys7dx3k6xE6RdO1nOX7qVql6JP3uU7mJL3
 GJTu8izkT5bSbfjwRO/aVAdsi0op8DE/qbq506Uqqt9SQv0Xgpya+HodLrkOupylftp+uoZFNeH
 OqhknvuoS7dFNMyGnRkV5pze5MplbkSGhcZlno0n5xN3Doa0ED13jiojMCJsXOOyf6SnNm04f88
 uSkfLIKDshZ1VMOBNbTjVV+7a3wQWS4hTzuE4WZuVMKxLE+lfiESuObcez+gl5Jp3+a0LhIncXC
 CeXp1HIzFBND/yMjYVFgM5eNMH/xPRoo1QoM3GYdcKyhD0dztbI5TJR8rtuye+qnq5o48p1LLuH
 3q0lKaEkc5u7DgCJJJg==
X-Proofpoint-GUID: y45TPGHogOr2H_mtljgId3GxFe7MKsgW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290040

Add the wakeup-source boolean property so the Type-C port can be
marked as a wakeup source, allowing VBUS and cable attach/detach
events to wake the system from suspend.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
index 84ab93e70d99..1b16e32555f9 100644
--- a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
@@ -86,6 +86,11 @@ properties:
   vdd-pdphy-supply:
     description: VDD regulator supply to the PDPHY.
 
+  wakeup-source:
+    description:
+      Type-C port can wake-up the system from suspend on VBUS or cable
+      attach/detach events.
+
 required:
   - compatible
   - reg

-- 
2.34.1

