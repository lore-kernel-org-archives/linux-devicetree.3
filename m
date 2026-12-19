Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679708;
	b=J2Ebr/SeCozAoXd5r5VYodlX0SS6IcyxnJAvOoyh/xB6JVo1aEW9CESlx5b+j2PyL3bD
	 lt6u1JK+1r016EvjIHSA6SzN86wBM+/PT1eo9f1PGE0rfmJ1oPNek24lJkWPj+Yk8WN7r
	 EnYA6cC8Bqw7pcdIQxgaMzSQWTc3wZSCMEfV4RJfcJ22wkGTQn8DQqO9JxkJ6EUDWEljM
	 VrCFMZDtRUy/uFOr/s0/E51ZMgb0NzbRwhFiXwPQSVlzl8XGA5PtJbqWp8c42dAOWbU76
	 Vx5ix4ZlnzYZnKNz5+c1n5s1bZc/OP+gsQc+ZgyCNAad70Un2rDUPOTO+3V706/aI1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
	b=KHGzAbXl/x3l1Dt4u6GFB2tUsgP3IhfNqTpR8iooMkFcBO/rfbwhF1OU2tlAKa+NDT4a
	 wrZ7+ltboBuacfxMs0TFUObKKAxwRkBzw/uNyAwcz2zaAedssLkdV1zkRjoFRo4tPjHBu
	 eQkAUrOluZQ16WRIFBqc+b4gXHQA7bohAY496QK2gRp2Ci4oRygTVNDU6g7teiTABTDvy
	 NTaKvuFxVF5JEyCVuJCzcq+Eccbr/UAW87BF6AzzXLRgPbcvseLSYdG1QGM98Z1nOW1nJ
	 6ipvwq266S7RkJhpxisXvpp0v2Y/hd7bHAnMcQMT8sGRMCPEJS4H4R5pbZllVNfeBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ma92/27V";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE65606A33E
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE65606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ma92/27V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tls03004122
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=; b=Ma92/27V3T47MIwB
	qR3gZAU2jCBjbg1HrglRpCKpQUG+7lZJ9BqAhRlD4JOIn/2sQjn/f3ti1UU2frnX
	it5BsxqJZLZCR5e+PurZdat+r7u5xIa3bS19/8uZUCcazCI3VK4g2sghrsTQktPZ
	rqA28FCn3MYz1j0oaU+raKjFv7ttETJTQbnakgqxFWy0fAv7y0huDr55Q7b1eENX
	M9Vzyf4dZtQHyA/u54kvrWXI5VJk4g6bEBt0vHck11ez7/HXBOy7fLpDKbKqgfdI
	nQq/7RU6C/u1wAOb+yG42hgtufsICrvVh7nbNEnC27NtKZaeYII6zIW4Ls3C3jfw
	iUz/hQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rk2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:28:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so5173331cf.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679706; x=1798284506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=cUuKUpmGRld+gx+hYGklGJHgj4apiBYBQfz4gpOM0ySORjJ/nCgr5JRDD53Y/zzox0
         yNSuxnCRmRY69xXrCqoquthfjgWGDh4/9Jsm0L0dXLegQrMymC/6GZrGXpbV9Tq3jqjN
         carwmbNsf7yhqhfRww98Dj2fCuQL+3k+H2uqJhpXRMy8p3ShpljrMlRbufAo9VlRlW6F
         tptdG1us/4zgqTfExSEBXuDNB6DRbPj5evUfY8GmmKivBAlpS5JL1hkaRYVnExbZ0EnD
         YI6bvyx6W+NSEjZBaWK5KPjr+V4nPS4dHGLkRWALrsmkI+tkRv/k2bAVccyRXLnVT6mp
         JwYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679706; x=1798284506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=JOHHKXfCds2+zkK8l3QJHYH7oczUEvnmWfZgCjk436yPHjz3UHzIBNIwZy/aDBgzwl
         I+XuOOsfpfWvJpgp48WAMd/rEWQMeN5IHiFNHqtYmdIvQvGnQn7Ery+I+goQJZnigrOL
         jc9rEA1pzh5PeK9wqBymAtugkwz4N8AJ8+8osxRa5JEbrKWE/XPUVXDR9VfopbZ0rcGh
         E/7tSWMdhK3ezhWGzTU6o+PlDXJWomFkvHK4EezrGblfMYN1LAU/uEB7bmT5YIMc7Hhz
         wodIb0RDdeqC3BU5YB1YpxG2Gi0uUofS9oHEClZa8g/CGK7lP17EiWV437wHH+VTep0U
         9ZvA==
X-Forwarded-Encrypted: i=1; AL+hErHKXp5VcH9vaKyHh0TPW3dtCARx5mLz3RVRCTICHgQnCaAmkqFfv+1NrWO0ekuf6+tS4fHQHirTdlHn@vger.kernel.org
X-Gm-Message-State: AB4q+uGQnfnBnHGkErLpbfpNscSD1VUkj6dcKwaB3sXUhbB+PeXZE1YR
	4t/+/TpdouS1pXHXkarkjZ8gzCVDnyCovIcfJ+o0MZUcRGOr9/yZmDTJLzMPjxV88D1AJiBDkex
	doPGWSuR6KFol2jO+B8P77H22qRbufTNEojKjUbvsGKAflui3qrv0uVKCX33kfqcJ
X-Gm-Gg: AZFdTZeYVu72561l3G6+ykJiVZCNCa+eklV/yWQM48CkPvLNKdZeA3YIQWJh417N1bP
	1x6sKxQMhpT+Q/MbXnyeetuy0gLZeWiZv4QS6pun5lk6ZxnPeu6wecEj+HLey6DykQxDmynTdDZ
	kABCFF90O7Hl+Q5O/C6l6MRN5fhxd6T1fHjcdXsssR4nFaA3t/zeD6qnm/1zgaI9gv+f1zoys6i
	VfyGsok7YcplPAvMxPrnx/qC/E6R0lYfgHK6WcWh2LYs/o/x5cSNC0SnINLG2DFF8521BEdMYw6
	kkpFzch0r7C7HB8rR8ekB+PS+0CWYeN8MfrnfWhy43HizfqD47Mr4bOZhOkTJ1RIUvyP4c4+p2z
	SW4799W9Y2Dy3btxfAIrWl0eB7xmEv5YX4ygTYAKE2DhheTuoN8GX30uqtQjWZ9bw2pvE3vWoWl
	1qrshsnQ==
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465411cf.3.1797679706038;
        Sat, 19 Dec 2026 03:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465041cf.3.1797679705537;
        Sat, 19 Dec 2026 03:28:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm33612566b.81.2026.12.19.03.28.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:28:23 -0800 (PST)
Message-ID: <e16b5512-6016-4d13-8f60-a76539cd5423@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:28:21 +0100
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
Subject: Re: [PATCH v6 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX+I3GIublzu5L
 zG26wYy7j/DcGb5Vx0Xd/Em8rLnKYUOM4qTnEzeSUT7gbzLlxab/LmvINhU4CrHMqJshQv/09GF
 ycvVjZQdO9zhl1cjr4HprQT71DTZoEg=
X-Proofpoint-GUID: xRBhfto6kjtoekvjE8i7XakULwErjaQd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwrRMmqOOsjnV
 nUQGkvoxUyU5Z4SyBbqV43KZhJybRcr0+irONDQUM1DYyXxJwww8LipgBFUthcs81MzXjO2Kwtq
 7o+/ahz6NH1YIi/HGak+NRV1TTJXgo31AV+5DDP22g6w+Q6oYZHE7jgah8c2D8UfwbZaPxWopMc
 aBTLHoHFipdlXd5o+tg8yu/m3qNyAYBR2S+OYhT5hePIuTxoe96cIN5kEkOTNGkoNlyBu2AYqHa
 N2EF4EvSEIPogrQxgprVgUkajvJhWt3VkN33EtI63oDoSs5RIyyXS9Gpt0b+C8UQHGcoypp7TzY
 VP48OMppIo/Ryz7JAzZrH3Tzue6qMKD8aNpLq+r7QyQZbP6awjLHMGpSJmbfRyKNK0QWI0gjzvp
 /RIWqo0D4+Y/unItZ9CzbIMy0vpyLufMmpHu0DA/DrU/P39AdskM4xPlrJ6TcLdaM0O9LMIy38Z
 dB8GuyphZZEY7qBSHDQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266a5b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=huH24_qh7wdzIttrZqgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: xRBhfto6kjtoekvjE8i7XakULwErjaQd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---

[...]

> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_pps>;
> +	pinctrl-names = "default";

This can (and should) now live in the SoC DTSI - the PPS pin is
fixed-function and there's only a single correct assignment for when
ethernet is enabled, so no board should diverge in my understanding,
whereas the PHY setup may differ (but it's now contained in the per-
device PHY subnode)

with that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

