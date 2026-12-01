Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140089;
	b=N1V4OP/xZe7pmG7+wkh41YZ5ThG+4qFE9CvBm0oDs8uoiGBNRhfoevEp9W0DhPk31H5Q
	 xQtba+xz1yb7qRw4JEmjuiGcOf5v+0Z1kjZeYGZxd7RFxPR5W8S+2vhCNOU/wlSP5Jk9K
	 L2rBJ22r8pkt5QYaMC4eXwOUpDpe9JikcbCh0z4z1EDwyZvyloq+tD18pwTSGpj7/flRX
	 f6xUOh1kSN/rqjGkw5PqzBP+uiQFBx5zM0d0iV6NbDBRkzrLXr6jWGXrVrOiYcVNuIFie
	 IKkb9XwxO0CraB6yf94d3FIrQEnXET29ApAI9V7VoiWVQRFwxqaIGbORwqHXMBkL6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=;
	b=ANxiJWQd7k/RhI94uV/RE4TYbBnoeMFO46mQwecN3DFegy9Shnf+YKW/GjbvSSY02RV2
	 AS4VYeMFPbw5+WCrj9pZlplvOl01ep5J55DWVsRtYtPailWeKsQho4ZLrlX5VVz8KVl8U
	 OhByoRVFnZ/F9JO/g9hO1OOMT4bpXaXmPEe0GKf3i1EjL+ZEP7U5zLVN4VJOUR+4MtuRK
	 P8zVclCn4mSZbd+5uDXuzaCpGn2GXdnY7qpEvUHqDhIR+qucj7hxrlS/MZZVpkJKGEztb
	 JIYaU3Oom/L730QZ+MLWIBQwGwpMV0WGoT56W/f5CQYS3iB8HmGzsdSbPfM8cTWuwXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm6iSpKc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L1nwgzK/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7904A606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7904A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm6iSpKc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1nwgzK/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oUO1996827
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=; b=pm6iSpKcChPxDARN
	6Pt4IGVkH9rDpZGtCROtV/iBSNKk8vraR3Oti6NEODgBzOmZ28yuudGCMkQfHVAX
	K6Kpqg9Nm8zxmKQdF5XCfMiBP3lxf0952jaU0UWmPaN2Krtq0lahhIm3vjgE5TRP
	qG0pe38AYgAAixm5LggdozQE4ftOB9jbWJJBw124nBEo1+WowWXVnOXYYOr1aAIU
	NH1y/Otjdy5/YpkvZtqwa0zdN3DLfmk0FXgRVpD/BbaczDgO7Qo2m6AmvE+b679S
	WMvlHb20LWE9kFG9ESdTNbNZtNnPUhitRBoPi7w+KS9KtwwweUs92KTos0l7t2yo
	+Xt8CQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm2ht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:48:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so364966085a.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140088; x=1796744888; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=;
        b=L1nwgzK/X5qveElsd+NK2RcoseQs9F1zNTn7etPrHBnml23vpOGQNJg8dRgfNvWfJ3
         m5TeUHEj4RyTFr8oVTNLEsNAeaQzy8pi5fBXha5FwlmXUYddBOe7cGeqqakKmzvG6fQP
         KpVM97ckOVkEnSitZbnoOhGZnXCLR7ThujHYlif71GALRDY/oIjl3tYIN2vx6/FTNN47
         8CYa2WZ00z1yM4JzlV725NWolGsJ485f7TxdJPkZ6l0FJYUTFAriutdnBC62DavZ2cYy
         qcy+j9eAxiEVVb+Ztj1dxJ+L0Ka66qLw1paFHNLRamu+dak04NASXhMsZsLXBSBLXe/o
         /yHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140088; x=1796744888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=;
        b=rx92QG1xlNfUzbop3bN+SHh0x8ua4/tIKYMej/woiTIgeLD8n1lhySr3TMqxyyx4U/
         QQXqQif0uohpddZpOg4FQGwUPQyAaHaDNmp7GMywEH62jqUmh5+fdK6/maX+vXg7Wl0N
         MSmcaSPFWP1g2Waq1XPxr3gH+GcB6NocKkT929fVg9vVmDtdmKbYLnTohKLlfCEhCAv8
         SnXh8kA04rdWaw2bzbL1jkqeuV/crNce6nmfXlfDX0IwSSjtI8mA8SwEvnhd1frmFjsc
         ww7tuX0l1fc2bQ0wthuL5gOvZyOJMZngxAZkhVhgTJ92pKB8Wv0aLwpfrTcAFNRPzp9i
         dwzw==
X-Forwarded-Encrypted: i=1; AL+hErEt1TnrtRdFx3I3fPehis+Pmxr4ruza7tWXQSZiBJolvXi0A/lssgR/SW9FsSiYraf0EhWn+LrYLPcx@vger.kernel.org
X-Gm-Message-State: APuU4Z/6x9iGLxFSOZv8pUbUt6UyyCQ8ep6uZ0CwWbdbU4k0OG5G0CRs
	3DZD+bZMKJzqhrtumYgPAC+i0jSpGf2OY+hPf9YMOmz6+MfCXgqPHrAYCGetv17fu6vxTgbQR0C
	bL9HSlWzh77Xf8uJy6cRJEsW20ZsUWolBC/1sx8BmMtGX2rW12oRHSFWqln8WVm4O
X-Gm-Gg: AZFdTZd9dXGGXZvlfVlkIS1FKjftW/RMq9i8hGutu+QQXk9B31J56YxFocHvz0lvuMg
	pTqcN1WLtQ3k9ALYGU1DzGHgvKLhry8zm343w/ix56rn9rpAmUlPpGBAPjKw5rm5NQDOs0H5WGC
	B0Afcn3fWH/ZgA96sjBj/ZJ5mmtrrQ3RXK3SQjg5EgNhrm8wqVIr99MT6ITHtkLU4pIA3GVFEJV
	sdbtm1BIaf2UMvxpHbTgM6WaonHx2S4IurbwiPSiB5SOjArgzQzrkoQzt5NCNzAN0D8MPw9XyG/
	FS93zJfRzUhg04CX+31jk7dDkzqqq2v9nBrzSBOXXoO7QhzUo84Z62xR3ELxDXDoCvdVQi8Gucr
	msv1vVUk1Tpa3NZVG8wxTV45s0uuqrCVqRtd04wxr+PeK9qCZy/0kApTctzKROfdm1zQBzkxVPI
	MGTL0LNURcuQJKeNVRT/LBKPhiL2O+pe6xS0m7i+RxUtnDOjYaofllQenO9fsNqE8=
X-Received: by 2002:a05:620a:2b46:b0:93f:3e45:a419 with SMTP id af79cd13be357-949ba9b34e6mr6619599285a.38.1796140087256;
        Tue, 01 Dec 2026 07:48:07 -0800 (PST)
X-Received: by 2002:a05:620a:2b46:b0:93f:3e45:a419 with SMTP id af79cd13be357-949ba9b34e6mr6619594285a.38.1796140086797;
        Tue, 01 Dec 2026 07:48:06 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:55 +0100
Subject: [PATCH 5/7] dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing
 parentheses to pins pattern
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1255;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jkTP9Tj2LalKIv4g6FESB2gzYeQu/1KFQnHEjROatec=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqST0D1aWfq4lMPgMn779f2Pa3WjfAugs7Y
 Z6WjmeLTASJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 w0VQEACkV24mRv5oKbM2r+8sCpe1b18sFxJvlQ6jhFBHhtszNlb+nkV8IT4J+AJKvuqkUiigy9L
 JQ05JY/OESJMaATi8qA0gGkoa74ilfXFJQCesLBCuvl3MdxzevnHg4Ctf92KZCoXeO9DgXsoVUA
 +QOWiceXuLq0rtZ02b+3CnoiO0WTm/swzeUMY9BhKf/tzu/EdXSCA75iZLQ6hze0r8torHhb7U6
 zT5CdtNnhb3yKKzQtkh54W/yHys4FBNgmMsbl7I3u/O5k0bUURE6Nhv/Bn/T+UsluZgeS0Pu/nW
 nQkUEUU6KMARAOAigCaZj+bNjda9gvmC98hUIRntUH2wdbSiXW4w3MQJzLAwbhOg+oh5sH+KGZK
 HmDtwCSQC/0Kc9My8z/VLuVI49x0cYNW7qnpEptda5plaPEg8Rd5qHsMjbCzPO00Ku+teMGLIc6
 r7cN0MwS36YC2HNZK+jIa9RgM82Td6KKYuYgu37p9iuB06NbW/vY0T+H/sFaNlCeFUaZ41K1bNt
 5P54Ql9RiDX8pqTVKhNBSx1YtqD9qoxTTLfq2yYR1gx/IXFgEdHre528E8n9VfnEciFUGi8ch5D
 sbje1W1tk4JC5wBJbsg4Z3pQ8LosSIRuS3fg/tfTkFU/cx7CoEd8VNojwp2Un80aBlrUd89i0El
 sm9AEueh8eSAwZQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eec38 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VVo0nQLqfSE-pecUwQ4A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX4MgbH4fKbKV2
 fknCK5PEEWGU4LqBmfVURzE1IJdhd0ARPB5EocfEWChr36Cmm4Az/ury33xNM9zziFp+Tb13Got
 U9OfHOjbNGM2eCoq4Cx+dQCQ7u4eWyQ=
X-Proofpoint-GUID: trOPn0TfFlGbeOc5KsauEp35Eap4-fge
X-Proofpoint-ORIG-GUID: trOPn0TfFlGbeOc5KsauEp35Eap4-fge
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX329wy7pQ/Ivs
 CZ88ApGF9bCTI51YmQ99rMNaHVlKIzBe3Co2aamhe7RJ8j44xIR5IAhltGhEuuhvVpsFb11pDA6
 2JjRm8DeNbaZDJVwZ6NxDPYqfQekMiKfpYETuAHYqkbO1lkkj+8dCJTLjriWHlR6xbnwC/Pt5fE
 T9JToKyad8WifmEaPKGj8M8W3nOaJ8cmIGU8f+XQhCubW/nOaTRYC72PZYitIMYrkl7RrCsEuai
 QkMx8cwJrsX4GtI4VmD0ewRp/YnkgC4IupNegOyh9zPCKC5ap/CrJdGBcBMcF6Ce+fvRhURBVPQ
 39+/Zol2OoyDN3VllQUwLlvk9fOAxHOrwxa+EhZ1bMxaJZYmaoIx16aNUzR7BZbnjqszcvrBkkQ
 TMnI9+Q+zPVBgEOwD3bN8uejssNPDewTxrAx/yu99zFP8BnUIEbxL4fcp2qh2569LrIBSHsE+3m
 T8SqDI7YS0FMLVjGjqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

The alternatives in the pins pattern are not grouped, so the anchors
only apply to the first and last branch and strings like gpio9999 or
gpio1x are accepted.

Wrap the alternatives in parentheses.

Fixes: d3decc70d079 ("dt-bindings: pinctrl: qcom: sm6125: Document SM6125 pinctrl driver")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml
index f0c3a8806972331a7f6affcfba45b3228819977a..747a924da1ec1ca2403bcd727af01604f4dc7b31 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml
@@ -57,7 +57,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio[0-9]|[1-9][0-9]|1[0-2][0-9]|13[0-2]$"
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-2][0-9]|13[0-2])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc2_clk, sdc2_cmd, sdc2_data ]
         minItems: 1
         maxItems: 36

-- 
2.47.3

