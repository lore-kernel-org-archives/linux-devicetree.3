Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983683;
	b=gml5tNq8yi1RlfzTsP+zG9XqY+TqNinZmsM0c873U0m5EJjkMZQ7N3lnTKVbU3Ic4EZs
	 3u99OIDg3r545FGKNPuolC41fiG+dr+qsVd27TYYZOaqKIcVHOMUxpf9I8e+7K83eZdx3
	 vvaBkebAA7eOwFqWvHuGIljj/DLlsortGgy8lgvIgqckbHfo5n4nf/OIxYUOqY90O77yb
	 iBkjo4GG6gZg/93iF0MOBv2tRJwAEnkADGDUoi0GJhvUE/JmPpa8AoZ8Bwx3e2qP0Rsy6
	 81SR2hfAajoO1IQ/9ljM992Daf9F/w9E/wfSORvRLqi7Zo10JF7Xyh5KnHioyH29lOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
	b=bEF1TnVkSYpWwzda3jFclJfNYbWjfSLrW9m8i2Yt6mFB39TVDqk23VoPtUaVzx3SS125
	 eG4th0/DUla/VpHsk8vS/v1ZaAaZ1apmLplbQ267NVqkTf0k53oQflo9qnxQEzL0mq8Lz
	 rrlBqFAES8PXWjgjLS1+WaaAD0n3zU/jlO5hFQkDCPErI5XHttRBPiSkcr+8VbUTDXCVC
	 SxMbt5KLlvO45lETXft2+zxsNnS7bIy3XWxEG6gT+rqdHmFzPVZ6XfUY88w7819YL1QM2
	 qfpaxx8El7RH1uJ7C29HeF6XKiXk4G9lH11ikHJYvRr8NoyHYQJVUiZ20GK8GoLqckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884C5606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884C5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p8VN130782
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:08:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=; b=muIC+0Z+tA9YmbmX
	fwzYns8mdS/wPpYcCyXJ9IcfbI2nVorXo+AlUPq/19Mxrsz1615/3cT40+3wnR1v
	i+YPQ2Wyb8SGsPm194SgDbJbDfj4SIVNdqu9kfwgqT9BOcjHnMS/cpI/0repRidk
	t5ohlJ/oe7B9DL1i3MpbVoBaDY+qQEQIAdBZHumzuzdTc8ndJGNL3DcoK5t3PICQ
	20ACTLauEUVbI1eN+VZRiEJgac14pcsy6mnlI+HEtuuOlROc9mkDoCTqAgY9bUut
	JLC03Xv5jnW2Nmz7K/qKDjbGYEbS2ixn8aptesshHz2Afi7tKf7QlWM4d1Bkgm3P
	Ww9Ejw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gted-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:08:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so13233495ad.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983682; x=1797588482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=ELSsu91hICJYXRPSXnS0slHB+v+EUBBFltwS7fIrb4/x42TEunnrhdRZKdKaQK8/F/
         X41rn0zmXzjHiPpQN7EdmBfsjnTANaqzgce5VS1KNqUkRHiWQIpc0jeJlwzFiJM0PM7+
         hlvf5Oq+41ZJnsRMG2HoNBTwoP6Mpe148X1HrDaNZgeyY2xQ8330Ze331OiDCFK11lCG
         SLugPXJRiqrucv1SgObQS0aBPCMgxFQdQaGPBHtNdA74qdJyIFy19jzPtVeJGE/tEY2m
         PxddPPNv2GkKCMYf2XCFULF60NUfno60PSQd28PXdFEwY5aehBVkXoZ7897M1iOSu/Tp
         tPFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983682; x=1797588482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=m5pFpaPygpv5+ni3wHTO+yS27EtYo878QRUNz/5OTdU3wlYAvx58U1tAcKM4nNKqck
         PTkrDAAWMufO2GR+/EejmbgWdudjhmawWq2CWNs4nGCPjSGegBQ4JU/jXHdj58E1nOWW
         X6j7gvKbsywpnz+fpu9gUY4T92L16wouZDwsbLC8gMCVgGi0bdInQ6EuluFNuA0ZqdaY
         lMHNt+OsfeO8iGUJCIk9rcSSITqn9hiJP/DLqPRFhXbZVRH6g7zXeOaGjkbx310nw24i
         B/YKTGQnmmQRwOkzOQTQmZbtZcKxlZYTdOBeutejhMdXx+/xWXGS18Lj3ways4XXcZOY
         PSQQ==
X-Forwarded-Encrypted: i=1; AL+hErHCEzgILCXAARbi5t4h/8Ee0O1tpXOJlMA55bnvVfd8vzM96KApsbi6p26bgCk8TmkKMRnzXW+yp7mF@vger.kernel.org
X-Gm-Message-State: AB4q+uF8N9w6VN06SqzqAmsIEGdV7T/ZI9zV6sfgZ7BEsStXbPze6vO8
	sOZCCIkQKWOYwLMEANxXmfVFE+LX49xxazTCaDqDSn7jKVDM1oZA3n7R8u3TTjSy9Rn3RKk/J+Y
	lZzpdKrwHS3kgt5riorY6esQLjxxUCTUrOm50c8zDxzDY9UHXeH0P4H7MxZDpqo7ZQdrB0qQd
X-Gm-Gg: AZFdTZeN8vE99ViVQ+SSdrVpYRO/NptsvDwcGzW4f8VQuSHgmTtRO9bSTbhsocvYIbT
	f+lW6Rj2+GiM2CM4nqA3aA+1Y8xx9vMf1A59fuY4rc2HVPlmynsgiVnVNC2hnDuT4GilHLkIG0A
	3obVWOmsS034TMfGDYRyb2Xz7Raz7fLaul6w94F4o1fm7WqS/qVVuIkHLeQMjF15iYtpa6ymSRx
	wFruzsqMkbyf/dlOM3aXLsdwHaISAS6GbOj5G0zt4cYKCTpNyY5ztcX5tMxei3310ajHScwhUs6
	JA1Vbpb1jNNlW00sfsZUSJG+4qCpOFK2tn3Brhy7Hn43FrXjKe7ViHtDQrCbLEwn+0mLaiHZl4A
	dE+9XHmiP2dnnhZ4e3OMJscq39ZUItitinucYp/33rWQK1vbLI/2MTomnW/rN6wNUKsZ+VWF6RP
	FoGNdqTUuUueFLYTp3YrNe8vu0GiIZEBJC4eu0
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24421055ad.55.1796983682109;
        Fri, 11 Dec 2026 02:08:02 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24420555ad.55.1796983681479;
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Received: from [10.133.33.51] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm13746505ad.70.2026.12.11.02.07.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Message-ID: <b9ce6f49-02f4-4f45-978b-bd2a28ec4b4e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:07:55 +0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 1/8] dt-bindings: net: qcom,ipq9574-ppe: Add
 IPQ5332 support
To: Til Kaiser <mail@tk154.de>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Lei Wei <quic_leiwei@quicinc.com>,
        Suruchi Agarwal <quic_suruchia@quicinc.com>,
        Pavithra R <quic_pavir@quicinc.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-2-mail@tk154.de>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261210193823.1419650-2-mail@tk154.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX09dfAIDEsSCN
 szhyx39F1KhelW7KB+o057/o1xIHp85h8bQuqhuaS1ELmWjrfP6KCzIUqrNj6EAhT1YIOVHIe3N
 B+xHJHO6/OGqNww+X1GHHbC2TvscTgGXNMxIlxJ1qtYerhkTf3lMK6AmdJI6DPZsuKR7r/sZPuD
 gaiKvUMfe2hmMFcgfvzYUJx8z2lRQJcIz0WE1vmuSVu1xnKg0TrZaX37yWY5mb/RbTtOB0C3Xfj
 lxz2k4n+ZMEQIW0KvD2oIdreHzLW2zZRqju9cRuxzgp/Eh72AcURS81y5beKVrZPVUrJiXJip3I
 3Y0t6emM9XOu8zlY54fIRoEAnI/zNX7GHywmlbpca/2yGs22K1Vrec1/vqFp8tL08ztMoK0mY/X
 YbJbF3o3assnwaIxhVWbcLsrxFTi4P9PbeWeciV4L6SHcUNGRxLUaqbtIJdfLp+Ajn40poc5hnd
 GDYtoQay80H1wA6z5UA==
X-Proofpoint-ORIG-GUID: WCDbQbFlv6JyH-weTtv6rZEPAd24Wg9X
X-Proofpoint-GUID: WCDbQbFlv6JyH-weTtv6rZEPAd24Wg9X
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bcb82 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=nSWylTmFGROYY2x7j-oA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX9pfcGi5uUxD7
 NAIMzP8FeU1HG/wcG5nqTbOF6/J17LZTE59GjT734rCHTWRaA90QWG0ZdRMFQfD07kDaB51OKKt
 XplhN+zR5BYkwYR3bNpgd3lvA2t+C6s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110040



On 12/11/2026 3:38 AM, Til Kaiser wrote:
> IPQ5332 uses the same PPE architecture as IPQ9574, but has two front
> panel ports instead of six and four interconnect paths instead of seven.
> 
> Add the qcom,ipq5332-ppe compatible and constrain the interconnects
> and port nodes per SoC. Apply the port-count limit to both container
> and port naming forms.
> 
> IPQ5332 also needs the GCC IM sleep clock. Keep the shared EDMA sys
> and apb resets, and constrain the PPE clock counts per SoC.
> 
> IPQ5332 EDMA has 24 TX/completion rings, 16 RX descriptor rings and eight
> RX fill rings, so the full EDMA interrupt set comprises 49 interrupts.
> Constrain the interrupt counts and ring names per SoC as well.
> 
> Signed-off-by: Til Kaiser <mail@tk154.de>
> ---
> Changes since v2:
> - Dropped Krzysztof Kozlowski's Reviewed-by: the reviewed binding used
>   positional EDMA resets. This version uses the named sys and apb resets
>   already in net-next.
> 
>   .../bindings/net/qcom,ipq9574-ppe.yaml        | 91 +++++++++++++++++--
>  1 file changed, 83 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> index 96e9b9420892..f3708a33ce47 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> @@ -74,6 +74,10 @@ description: |
>      +------->|             QCA8075 PHY             | | PHY4  | | PHY5  |
>       (clock) +-------------------------------------+ +-------+ +-------+
>  
> +  IPQ5332 uses the same PPE architecture with two front panel ports and two
> +  UNIPHY (PCS) instances. Its Ethernet datapath has a CPU port (port0) and
> +  two GMAC/XGMAC ports (port1 and port2).
> +
>    The IPQ5424 PPE reuses the same switch core, but wires up only 3
>    front panel ports (GMAC0-2) and the single EDMA FIFO interface; it
>    has no EIP FIFO and no ports 4-6.
> @@ -81,6 +85,7 @@ description: |
>  properties:
>    compatible:
>      enum:
> +      - qcom,ipq5332-ppe
>        - qcom,ipq5424-ppe
>        - qcom,ipq9574-ppe
>  
> @@ -88,18 +93,22 @@ properties:
>      maxItems: 1
>  
>    clocks:
> +    minItems: 4
>      items:
>        - description: PPE core clock
>        - description: PPE APB (Advanced Peripheral Bus) clock
>        - description: PPE IPE (Ingress Process Engine) clock
>        - description: PPE BM, QM and scheduler clock
> +      - description: PPE sleep clock from GCC
>  

The GCC IM sleep clock is not for PPE, so it should not be listed in
the PPE clocks, please remove it.

>    clock-names:
> +    minItems: 4
>      items:
>        - const: ppe
>        - const: apb
>        - const: ipe
>        - const: btq
> +      - const: sleep

Same here.
