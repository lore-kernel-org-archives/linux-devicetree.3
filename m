Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582358;
	b=D1Pntgu/4LApB/eq6pN4iJWm8bgZYLQne+4vFrjBhOJh97j/WUmFi2LPXCYye25kI45C
	 Ojl8rIOiT6MOVG81CjQ8I/AjEUT2zjlCm33WnmGzFVhEOHgp/fS7uX+sh9n9drwbQnDqc
	 bGBwzWEOh/8YOsJi2pXE2Y29GcTQRbr9KSi2d6MZ2XGe5kErExb5olb8YzQpibSBdlrh3
	 vQ2abiRpFMWgkN3IMVLE5zzBOK8pb0OcrEAKC0GNorBd9l3BixUBTdAf7aPHyz3zXN2nr
	 G0NSgN8DbM7eyE5znOVbllM+ixPH/EJJ8Ipno2UI+Gtomyys8BdwxXoBYVizRLQXHHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=HOSOmNLdfRROkh0dU0JtcjKBr7i9IiIWNW4lPTRvpws1QymXjob1ofMzae36E7Zh+frG
	 qQeWCfUp4b9tfCShZ1jixzMDoCfbJxIqnQE0xkdNNkhivpjTlxd+Ztcq9gAeWYE41s2Dg
	 wnFhfffHIalbrnKyzF6X9uIKrFnadcpRr6PRBjiLFjoWTLtM8/5W8gwXqQ9gZCUzct+jg
	 LsLMgcahGUisoK+5KwvEO6l3hugpX0DY36hpnnHs0/xtqNigMf9KiRqA+E9p1UupMdMVM
	 dk3vIhSfFL/r8m3bgK8WKeBiLLeVjb6UeJc3/qSkxuLdQN39GsF7PptIG/RIYnx4dgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNRmXiI5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxTXwwL4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54E5606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNRmXiI5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxTXwwL4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Hc1844718
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=UNRmXiI5MJ8JIPudVzZMpkJInqL
	a9HeqjIK18MVpthynd6c/840NgQkWzKwjVoWqaCR7ZqnkYF9D1yG+NJAZ492lfyq
	xzmVNN6dp7TYIfMlHtjYfukNQeAPyqRib5nehtCYnHGxKd2KyvWKa7+RNBeF/SCQ
	i8lpJNhanjtaKMHGiHFjhyQ6dWUd/9g29mg1KutpDJ/yPbi1XR1QPSVVz/gwVkYy
	TS8+PYD3oV+KaJp6MefVnx/7jt5TPuF/hK7qq4R+SQDIhaL+uA08m8XXe2ZN/2mZ
	B2XS2AD306vGeBZnUiBZw9CrvvdZdZspunKTreYLFkeCF71Lr2L3VcSdZsA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0gn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4028990eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582356; x=1798187156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=GxTXwwL47ffbN7jAobejzGCwl7AIovEZXCIVRvKiAx3n7VV/fL27B5ZDCUEtU4gLil
         ykC6miDgzKlYi809IDmwBepfoi93qsMPo4h8DVwJVWWyFqxR6QJnRUwpXeduyAzaaSaU
         cYBOaKYBgVFnfX3KQfy6IbdiBhr2CxGAVGTp/qxOCD9wb0J5CrhMvZlcQelEARG1MeLk
         4o1JK5s85JL9j8rDoASuGzokVreM1WBinD2a8Wi8ti9r84TL+6tC/q1PcaY5icMMxtpR
         31GvyDN8eTVPncOFtTUsq8R4EbuPtFygCjLAXqn5xLywBcclPv7CIigrdzBdSliaMoA5
         jkGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582356; x=1798187156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=oXvsHHjI2uW+NHJCXShQurug2fWeIZCCOYKsJHGXqA7ddqwa/9Wy9KNfLIIlfaeA5Y
         cPexmCLRawP9q7/Bn0lSubLaEtGnWna67iNHnHxdt4wcKz852aMU8VTLYFx1GlJdB3A3
         Gg1BE7QkiWKyb/rYk1LRRtdUR1MWSqsznCDc72nJn0BHi589isliJF0bBWRMz1uUS0E5
         lTPFF7O4xsBtativGfcEyZJV4+bA7wNWi3mIu3iktEodUfafpbtjdS+TocL/jEZm+5cG
         voyBcoGpfl5PDuF0PCBdrlMBp1zL2n5goJ3hhK8/LFJdmaZaaMvS0i90gcuszjg+SzCY
         0eAw==
X-Forwarded-Encrypted: i=1; AL+hErEIcoWiWE8uKzXqEb6gJroDfd27B+GVvzK97zLFsLpnX6z53E3uBQTO4beNPSXa8/KvJ6QeHRMx0OHp@vger.kernel.org
X-Gm-Message-State: AB4q+uFhQff7xefkI+ca/1HWxrGFb7LWJV5FKPiu0WKEofRFVRtR1mrt
	ccY/FVCHHeXvi1CdMOEJsl7ephU2DeFK+R4QMejyolD0RiTBc84zzTy7r7LHHQjBLHwM5U4VLnR
	oACjUx8Yn1Cfcsy9t8b9E3XUGNv9SJBTkhmge2bbBtOYMC5kHnNps436e1fOoFmIH
X-Gm-Gg: AZFdTZePsJigd16y027ZFrJaa9rm+XO/NRLLNARNctEcFnxJVqp5AWCQuC8EbvkWBYK
	NDPJNQqwdj2dk2niKHdis4+SOTQsemPrvoQUzynJSAbsEGhLuE+in3xj16ZVYXoeE2/xW5hQSgc
	+n8dh43V9wb5T5Gk0gfUBr0weNJaSBcjrMjTG577YJRzZIpyk9FXGKN+3Oas4eEIMxFhlGzhE6E
	6ycauDKgW/xtRu6uMvvkq7+12QxTjLFUyn4AQOCezP2YKUjBaBVzMvP1ZemthPbN/vkTFxzu55c
	F8+Iz1W+Qiw4MWqo73IQf8x+UyuF0GLc4VIYX6e6BkwQ27Ar6lfnZrE8joWo6xXBhJMBFNDFvZJ
	7Hfl2ZBqzcRZNMl5hQ77qj0a7Z+vBMhCZperB7Do2oiu209rdn/z/wn5/J4b8MEywqUp9IdbYuI
	90+iKBqwXWYfsBRSZUAoRH8fxsKhAz7IHXI5VS4GOUGK0=
X-Received: by 2002:a05:7300:a484:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38a725c8abamr6160185eec.16.1797582355701;
        Fri, 18 Dec 2026 00:25:55 -0800 (PST)
X-Received: by 2002:a05:7300:a484:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38a725c8abamr6160157eec.16.1797582355080;
        Fri, 18 Dec 2026 00:25:55 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm29267944eec.22.2026.12.18.00.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:25:54 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v8 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Fri, 18 Dec 2026 16:25:26 +0800
Message-ID: <20261218082531.536405-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
References: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: qIr5K4CLBHLXvqbmJSjSbNKErI5sJ5GW
X-Proofpoint-ORIG-GUID: qIr5K4CLBHLXvqbmJSjSbNKErI5sJ5GW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX64aHNHEXSgHL
 3gty3JTJES3EQkoaD72Qipb7k7JudLBhf3UkP6hsi7LjORSiO197XYkl8EcX7esO8xHs1gozb5q
 lYr2Co4xlJGooFej4iRqyLcRrC6rshzJ88J9lK7/BhTz8Fna7z7BXtLdjxnLlOBrWPh1sNB703I
 tMKtMKukn285qzdZ9X+Oo6tA1bhVILvKH5qhuQpq4DAx3hFpC1PmjeLqDBXvRdLh8GKdqsjMgnt
 a2AeIMzh0e6uF9fgYn7BfHkTXyZe2tlpd9qNtamZfVJqHvZLNKO9JCE6dVs5v2EVXgYW7E/MS1A
 NczeMjHaMPEmjzVHNDIqzoB6Ik4pPqTZ038y4y/IwsNi0aBCWlHIPwHhHOgjt4RI8wK1I3KXzqD
 nqCuH7UH2uGgYKRjddaRNibpQpumG42EDB/wkVt5YpJ0ynuhp057O0RJzBFhf6JaUflhWO7Dd0i
 YCSi34fLRlYv9d8pqdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX05Wjj5dcQEoj
 Wn6UQ023Z6fyGzmEwXfyN8oAPbjM039r47eewND1CH6h0C27EENpmkMcR87/SRWhzbBU0ry/tab
 WED9Aoykp0S/VQt2jxYDC1H5RHwDSeI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24ee14 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

