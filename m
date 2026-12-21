Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860672;
	b=Ro/Yj7lmrHyC4MeqesedKy4fGxlBwOqVCfyyiVBHfqUEbCE7dcakNRrycErNuyx2iwBU
	 urktdyWFodEQB6f3AnIH5jLuJZiJKHPl3c2V9fOkR2TxJxfy4KWkHd/cQ6Q3MGAKIVuFI
	 eLleQl6x+VTSwbysAWSfIIgBOrYNMmriNNdgOrOXsX6r5ACSnVjDMocaxmjo8FRlOm39n
	 bHeNP2WZTOTsl6UE+gkhGwyip/3NerVnxx/30U67yeZI1Ckqch2PNGc14kmaXPCiSNndn
	 lb/aqvrxiqIl7WHPp8i4iEeXWhUI6Y7mIffiWX63uTzNzV2XGsbXsczwhGRqg8Z/D0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
	b=FCdLAj1JHZW3wVq4hVJ/JVK6VAuVagaR65z0/foBCE9WM6L/NZDSD5GLxHpnuFymay+A
	 n5k8qv99IGcy7BRrfp7YzCRIzpaLvQuUjI52lMAvZAcOblnmRlWHX5Tx4fUFmkdmflNJd
	 Ekc090rjpiOYf+gVDhdyD43eiI/ahi3Ah/thYoeMPiRWhiVz6Ax3H+cuwjHuD6ihvntP2
	 43Ac/M29GMeGtS7WQE/R2wlxkpQ6kRDYoxkFZTjRCkTKmIr2FjD9aPu3HE5W67NEh7url
	 vDKAovOdWNP0Z12Yz0i8c2qRPNiCOqlwSYCoImLfCyRTaAvprcAN0XH338LtnRDgFUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkbakbW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XIRLXvRA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F34D606A682
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F34D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkbakbW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XIRLXvRA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBhvFe435827
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=; b=fkbakbW485BblQRS
	NM5X4sglaBxm0ZtfJvB6Ux8TSdS4Rg5kLy7nJ2GzbtbSbLA8+27Bdg+3TV6XPtRI
	3I5g1ER84bP2VGeJWXXDfppYSZBgXbIjJrw0WTjmWEITNJBNj/AZYYi//jqsvxOq
	8o6dWf3hfYI2llb0VgtdiZgqHlCfB1kD3dio84BpnNTnY2zUAWk3wpQrUHpJ8fBc
	tubN4LbG8USZcJIpbCAS2UEWthrA7ecbjyPTa296Zi9kWzOKnmVKEMJQiIiVW6Qy
	OlUSJT67M5z2lXM8thCS2m8JdmQNB4NusFK2/DUELI1fxaTOE8XJQY8uKUCAPYRj
	7TpFZg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8bne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:44:30 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1ce9158e5so56047e0c.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860670; x=1798465470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
        b=XIRLXvRA7Zf8w+DeKKIwDIZUoO5viXkX8P8hPGz3rEehIc4bKEj0gfvqU2Hif/cHAD
         dvpY1jwdGHRkIeXb3UCo/GGdg+YBcvOYdnS6Yd/8nQMd8TJw9vXzXGd8j9IFikrxUsIq
         C+atunqRJVXZv3oDum2TBpBOXpAe8NaF9W070phx4KWXayOaUB07zfid5PeUFD8gjUbb
         TXdxvMyTK8m1Tby/ItOyp3ZKnk044qnHbG2jA6zalHewBGtI9h+C/nJCZItyy5htfy05
         0fBHNYUEFm8K2slh/LRM/djOotIyo7t6Awkp3VtBVgxMHePID7eDThFVM3JUQks4RHhb
         PSpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860670; x=1798465470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
        b=WmWkitBC67ct4c2qoEwG5u8RhhB1ack7JxD/AUxkDbmv1SamvvgC5jJYp1gcNf4pwP
         Rf2uRzDSQKQELYbFOAnWE0M1kTUin+GmGqt7Ytb+itJvGQ0V3eGmIFSv33m0j+qj7aqh
         zHI/rmKCJ398LYuZEueidIFTNa/Eu8Sj9htXsZ9vUVzKnAwU7ytPcQnBUTVMBVWJdmEd
         9LTEnCRu0Kv6cH3o8myWIeJshRcFpGoSC+D77h1WXRZwJsOm/aOjgaYwTBo1N6exzmh8
         qRdJr0SVZt8yzTcWkdQIRn+BAOuhOz0K2LIuEu/RFAlEVgToAN+swYXdgIKzeMsdNfRe
         pWPQ==
X-Forwarded-Encrypted: i=1; AL+hErFOR9EWWkZzdxUpwLoiQUB3kYWZPXSl6jqHA3al5/Yw6yMMX3mMu/LF1zcTBXYvss3q2zStd/C68PKd@vger.kernel.org
X-Gm-Message-State: AB4q+uFS51zldQu7D/GrvPf3mVk/26PJs00KsQoYYT8oEMcEdoyIzNzc
	RlT3GulDUkAX57wArEka//SBqfsLpqJV3Ff5riXNh340i6ao9+ZsycaVvJD65dIGWy6xm06Xcia
	Xe5AbfVAoRlDPz3vExBN3saO4CZC/u/TtzkWo+uZ7xOzPgS0RL+LsibBKp6M8G0tj
X-Gm-Gg: AZFdTZcMM1kjmoiu2UhfQuBZDQNfg2txFFVOkwXaFQnpkO76ujaeI0996QHIAufirT4
	NsVPYod5I1LeqnQcWGuB83E0fdRHEENndpkIoW3cJgoXUAZ2jVjdjKD4ESYZT14HXPXXR9Taknw
	FUTLcZHc7CRA8hUsz4WcfH/jC4Ququ00u0HAfNZxdcF6TgzjgaZ5R7PYfAKzaSbtlKsOMlGvvUO
	Ww9bBnOL0ah9j6H1rvDdABDAMLxsJnawRTqaSzk9hbgrYPmxFB26ILqL1XaSmKUmbyKVyQwwB7A
	9od6c86l7n0JyfHtP2tt2j2/d5jAbXBTTUPzqUqZ74X5DpT1xPfsEb0B2tTyKDb2MbsaGWLQ653
	/nXmindTD0lw2cYIl0Pa3F8NAGiD+G/BT3WW9R38jEF6nR9qYWW6SV7DRt9s2BEY8Np9DJ5K2pq
	Vf8SBhtg==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr2066584137.0.1797860670265;
        Mon, 21 Dec 2026 05:44:30 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr2066572137.0.1797860669875;
        Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm962527a12.25.2026.12.21.05.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Message-ID: <f076ca13-81b0-4192-80a9-b6d5a9cc4cf2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:44:26 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: Add OnePlus Pad 4
To: nergzd@nergzd723.xyz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: nX9Fkdlmkq3SKcYtLZ1ryX0jLcgs6MnJ
X-Proofpoint-GUID: nX9Fkdlmkq3SKcYtLZ1ryX0jLcgs6MnJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX4PwyvXihEPKz
 wxBKrQlM1heSmx8+cENKU9faHLGLPCOdMQ+61L8SWIlAczZAgHzZ3YUww74tSE0WFKxapKHM1oI
 27QOsl6jH9DUOqcUoAQZNidppLAktfxzyo1rE8sJ0sI2kNCATRu50QdH8nJFJc8wcH8pzfDSv9M
 g2kLDkgYsPY4lQpJ73Nr8IATDh1cRZBPhwRbs66Db26Y1+BCqvsHeAfMwYWAzBLNWQDpZhzlxTP
 WjXaIi0IJFo2zOGJe0v5SkclmwWL6vblkr/wwoexSodGPNU4QCT/5nPSMKXvuxva8sAAGezIJB2
 RZmWgt+6/5DaDI4qKi3RCNEgAA90y6oHPu6XbswL5LVjAHt4P7sJqvsJENTNpp61b2F8XcqPO1v
 orXQSustcNG2DR0Qed07L6fvPi2n9LN4Nc9UzpUgWgBeSOorMdy3nnvOrGo969cQTaelpJivuMy
 9gI7VY18kftOna0g3BQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b292d3e cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=_rQJ6ve5AAAA:8 a=Lsq1y_FD03O8s14b64QA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX+DtV9I5+jk/z
 3V2kh+ak0AqA4+CKncN/GZlST3yB918w0i1Kd+xPz4ZKY2qq8PGrJDWK/xuGI79f2TVHdoIgH8g
 yB+nDdDs+/00OBqzII7IhXqy9F5eits=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/16/26 11:27 AM, Maksym Holovach via B4 Relay wrote:
> From: Maksym Holovach <nergzd@nergzd723.xyz>
> 
> Add the device tree for the OnePlus Pad 4 (iceland), a tablet based on
> Kaanapali (SM8850). This variant of the SoC has no modem.

[...]

> +/* Level shifters of the TE lines of both panel links */
> +&pmh0110_d_e0_gpios {
> +	panel_te_shifter_default: panel-te-shifter-default-state {
> +		out-pins {
> +			pins = "gpio7", "gpio9";
> +			function = "paired";

I'm not sure the upstream driver supports this.. although the
bindings contain this function

Konrad
