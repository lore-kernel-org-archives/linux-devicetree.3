Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251774;
	b=XUxff1FRY/usCCb/s2C3A7WMpTD7UVx5dKf4C9oltgX0Uv6X56L+zSC/JQzfGKTZn23X
	 SZcEQGSWVDcTwL9z7jA/t4wl8WVH8EqVEaH2s/pNZeO/uohA9KjgazSoi44J9wWc0qHMF
	 cajJRnSiuFV9S+TlylU+ttsYRmCakskYvTvRFnC7PXo+Y5cdDSA7rfyttYPDKLjsNf244
	 RFSxQ5Alt0kQruCatYO/CarECeTAaWPbtJyVTnPjfbxIXRG96zO7IACk+C6gqi4Hb+1J3
	 3OAqYIf9nUsAwSICyg36ooJq8JZe1fULrxnG4m+19irlivKyowzR4EdRPmVhNuBxzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
	b=OltGC2oPqPGzidta/QQP0RPq0oNt75gRc8ap/JopJHwqqpZVGC2quPCy5k6iq4llrHgn
	 1iz+YiT3IWW4kW4ApEcdlQG58/Hf3eu9jaIaWy7iZyBX1a32mUYAqvH79Y73XMvsVHZeh
	 kqEdJ3gBQa6mqPX34FWvmILh3jvirpSA9bhq1cgrYB+GxKwta6GijAEgloU3nlcKzy9OG
	 jH61dmMdahlDroHgfimohD2fnk7CY5HGNUrbfQ3cT2J15dToPFojxVKZQqEJrO2NkI6Oe
	 p7fjcn7k1p6R2JuAk1YYoodbspRTJL9oCyq42q/nHw/0M8QGKzL00ywmdeikbfOkM0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWxqbO7l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGfdRZfl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B249606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B249606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWxqbO7l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGfdRZfl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHeE3634078
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BaCx8gYtL/eynF0y/f1eVfxS
	ubj9pVBKQUTsztNnE5g=; b=FWxqbO7lrndOQJFSIbuXhlZlpwvjwTKz+iGoaR1E
	OG3gAWWmXpuGY8X5nZL8pYe7FZRARwKOpcwYyyFs89prCPM7KMMDvi/mbgDdmNaS
	r0C3P7zu0D0U6XYyu957LZ14E29Rl1SHgTpaddDzpXLZ2FzbZn8LchT25X66loZu
	lydTGv+Ex8bXi8gsOV4aCPuxgMdfJP8z3gUOPEIzQuVr/bkEXTXjhRpsDoiPOTUp
	ThLasO/0+zDSN/FZMXjIr/dxvSSl65eYtnHf8xJ4Nu6Zaxgv+SlOew20yBaE5F1i
	yFLpU86ZtNA5b4UXZ7/hjFcj9KKafhZerQVbQ0rmFeZSeQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj6k6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:12 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c9caso1952446241.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251772; x=1797856572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
        b=iGfdRZflkI0e2JRDNWTEGYRinf7I/PmHRJ2DeFkIjY1G7dkLOdzU3lg9o53ILEfi4O
         WTXrDH7j+rQIiHKsQD5MfStmVmrDE/0AOBvHWtQ9XHIebNEm5/Jq+hGTUCkYhV1osroO
         j0uEZlGVos5hoUIZEDgt8s5+EpuKtlE1bfIIHA6Ppmhkwneze8dZc4fJ1V5aruzzUc0n
         sVNTAg0sHk1ZvnNuv/dMMVcokjz34A4eECRnrGh0pL/3xN63IRnxK1svjT6/0Pt+ARFI
         kXNe9Ls7IWOZvM+StbDp8hu+xtBMANosOvUFvIhfEDY4ZuwHuqkHsBBIuY0NlMlmkWqn
         VFNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251772; x=1797856572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaCx8gYtL/eynF0y/f1eVfxSubj9pVBKQUTsztNnE5g=;
        b=acGRP75ImQcb47CWQTqyW1Nkt7c2Te0Z8gXvO94n8p85AS9fA3rt/G9jUcGwWpsk8j
         fs34qqZVghpJ1xYgj9+JJnkSqN0vqmtAjfbfhavvO2GJA4kltiw9eSDrb/p8MxtB2BgY
         RG6G3iTpt8Vqc4hAVvwQT4k6q4ZTClp2B346NNuXzsu4qKSIkz15tH27T1L9lzrimYE3
         RiDnRuwn9MuYXEkHpO1vzLkm4YimsEtgDgeSW2HNz94LTqWuPNamkN2B9uzAxtXAUTsr
         D1grGimdDkLy+/3G97C02g/gKzDFlSqJLohmOsKqWboE2ZG8hl9agbQCVp3hoDcIsD/l
         eu8g==
X-Forwarded-Encrypted: i=1; AL+hErE2FhSOar8b/ngw/EW+3vaZsFK7o29ppGtm+qD0eMlrvO641JaF94/QIWtzjD0y8alZ5QnUy2muKF7i@vger.kernel.org
X-Gm-Message-State: AB4q+uEZXpMkmciI5gXOnX2N9CNyewtcDdHoUE6S9St360oRH7G9zz5c
	TSZwVYVJsBv7EZx4ds2DVl5AaVX96CE0lHhSokrfzDbO7dccu8G+6eOK2Tbh1FgQ/jDSMuwUrqU
	3HHv6QqRmY/D77Jo0UdmU/GG53YcZD0Eox486OYjiosacHl6eMw0Glt6S2p5rJzoy
X-Gm-Gg: AZFdTZcwSzA+z7xdqnxsw9vyHIjO4hbXnRuVmeLArzzV8SP+L9lpMh8dzDEV0hvDlyK
	TJj1D3rK8iT5tG01Tu66nw6UTdF33M7EWE2v/EdPtyWvPFIBZ9R9JrZAVURSRg+L4ogAS01YeCA
	BpqUjSk5vUtYfZRCPE6F1BT7Qlj46iiXSjKhGUKFpfz9r2rD8nm9wEVf1m6ZBD4qqSi3bDRC7PB
	SKuNjDrtsB42uBTowO+5M4FryB5xDi1wXqDL/u/Cz4NmXRBoLzzp9rrINlDD2boajIQwfL/0YGX
	0RASsk5vQAS/+B9GhYDmNehH8pwtvwtH6Y0XHU6s6Rzw1luSrEQ2N2Rxrw/kbEwqyag+O2RXa0c
	AQnDh+3DpBK7SOXLJnjeoMQ5TgJbbTgm30cUGhUQ7EyY+qK6zzo0a0tutWPhCY1PIfme3jrV9
X-Received: by 2002:a05:6102:2914:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7db8e1e0298mr2986379137.31.1797251772204;
        Mon, 14 Dec 2026 04:36:12 -0800 (PST)
X-Received: by 2002:a05:6102:2914:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7db8e1e0298mr2986370137.31.1797251771607;
        Mon, 14 Dec 2026 04:36:11 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm10763457f8f.8.2026.12.14.04.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:10 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <y4uaeaqmkue6omhhayqnfesdfuo6csvj77g2y6kdwhgwd4v3rk@ytctvctesxbj>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4qaMt/NOtqZU
 tyJgIVL6mggvRBPAzO2MkvpzAwTMe3Hn9KuGxEBS6sIL2nfCucpwz08bKdsJ3QuYElzcF9b7E4M
 tKHJ8G4Vhal90g2m16nSsKdnZbBfEqk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXzHvkB1sWRT/o
 zB4jgR4tWDMRfk2GOjxqoU+V6TclTlj1hKdWlZzVoLwbYrE3jaynHY5UawNU1JVwIJ9fyxXd/nM
 w0puXooxgJrgFwp5hnnCGahxddrusdXaYevubHjtn0lDnv9yxi+oVwbmFzg/Jz7yYbSmEbeaF3K
 SxZu7D9TqaesWNRDdTxkSRG4DzGkBpBsdQ9juaiW5EyW9HomJh3ehfanV4rV0EJrY7wy4AG8Bj+
 0odVvbVN/SKtOL3F1dX2vb0Yv9EygEg6A7gaHyZoaLcEYFD+ke+yzXMcpP4x0CBVdzPlQVpldV+
 A8LHUVZ+KNEUbES79uGTo/9e6wAgUo/ou9GWy57fQ/pF7/0+fKpWZDwOWGCwe6++/+os+HyL4NF
 vlctu/KBrrIujE3kyRKPlv4f3WlSA97QXOM+w0bfnb8kxihwGTi4B3LBAblGJrr49GREPQq72Ay
 XKaYs74Uia12xSCSFdw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fe2bc cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: qOBwlOQX9eEp_PWUvwhwKQzvESZUyWhR
X-Proofpoint-GUID: qOBwlOQX9eEp_PWUvwhwKQzvESZUyWhR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:31, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
