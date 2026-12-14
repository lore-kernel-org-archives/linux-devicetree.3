Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251841;
	b=1HL0iB48SWFZ/wPXg9ITZDCwwQK/wSTKQ8BKHK3oFC2hzqdWkgtU7aHfEvHQMcrc1GND
	 +WF2y8PCkYpBkeP62+1mw6ck/hGlGcoJjTT9CrMYh4l8fHc15r4v+tGxrsnzrzqkM2mFN
	 tSOtHS+5tKoKyd7g2FRKFSiROs3Rmhw5Oi5oK62+nQM4kCrxC+MtiMbDb0iBAn0aVe5pP
	 57KDukkyD3OItpCVvXQDkl7LWBVRxRd+5eU86NWQn9J4ugqYvFiNmr0GTBprpkxP8+Nsh
	 Un1nw5U1Q5MEbtUvG4uybRQkf45uqHR9q4fR7vljxEw9KhYBW73zNvym2O2/p1nDVog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
	b=nvofTLY9hpWDZ0B1rDj8ZGKUaeDVWAj5RncmyrqtEuw6mFF5diemi3/5MZ/FpPGcKU+x
	 +e8yqNQrUo9cz+2X8hec4KHkQcHCHN6z1O6Yln913yCnoJOtHp77sqpe9VC6gJ5ZtdCyE
	 1Q61N2UvI9vnPgchFJvgTngRqhDdzQw6x4z/H6udsVWaZFZqdg3G3jIkkV0Pb5srWHaCC
	 JZDUeUl4K3639y3rwpQuorU7JL0pn3SExGUTIe8NPFxP+yqjKQksn70xgQ8gdKNDHcG8b
	 Fl/MbWl+KeCyjQHi7akAsAhCKVTicQ+bkHyMdePjlJmqrmqkLKENptNTJC9phfGG63g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cz/+ji6G";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BR1/sNyt";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2612A606A336
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2612A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz/+ji6G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BR1/sNyt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFfH1994950
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=; b=cz/+ji6GiNn1BGs+
	VmpDPEsFpedMqRd1fjI0KqZRTx8gce2DncFuQsOTbqcz8goxt/aGVe75jJ0wmvoY
	fxy60cdMbJn2U8ejDuQIDMJtdOvSKrWBpno5+0vO/WDFfRJjbFYE4f7BvEb/5/KE
	L5bV85Y0rT28V14zqtdNRKWgOWkSxvNgUWgI68HYtEMhArViv9JMugCC89X0t+i6
	VyHOKZqgSFe2Tp3sDi35TsQobWi/Q+Ycl9cY34XudKsARomtT8HmTNSdrQbRZdGL
	eja/NjhLsH7SR5qCODPe3BSeI+ukEoNF0Tk1lXf5MmhpgWgr5rYT2H0t9Bp0sU+n
	wp/ymQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw10dr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so10935971cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251839; x=1797856639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
        b=BR1/sNyt17oA7broOGtW9G7NKFsCexaCFx1kegWhoes+8zwih6H39KWQxdvGqkah1+
         u4qv4wQUg0kaAjsynVxobSrwmra1/dNu9c4RqSy1gTfaQvMDZMZAMsCT/jelU7Io79Kk
         q7LpplE9BwPSKtFJrEn2a8K9PsGJA08T1BmPz1ZhPTGiBWdEs6rwm9oy0aHqdxXSqn/R
         k6qiKyUvEsYfIPmkzRgxuIyvXOrWuKM6rN3y9rfTUqkk1h1Z6viyAzLY+BbzfT76DQQ+
         IUJvjx8x7jnjflTabhvoFrBoCWWrlr4AgdQMeMj5idZLt9t3F64Xfecj01nUDjTJnxK1
         N2QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251839; x=1797856639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
        b=Qo8O1PdZrbAXhX/znv+2EWLz4pVbxLAGxjtZsfeRhkMWaABqby4fWaK50hb0W4sOyE
         wL5fd7CalqFT0V9whkzC9s5UFWmXeBX3ugzpuijx/RHgRtlF1qRyJS45gYFwYgXVWQPi
         mirwIFXPyUIYH4VEge/maJRP2Q7iO3StAEegL8z037ruiY6ANzHnm6emA8c9ufXC4lFg
         JmKJRD0Dr/9r7NqU4JUC5Dx74NRuYuq+o/gxv0h6J1cuN68KLenxcf2KSR4szxFVMaUd
         BRKiCDwJ45ug3J9pV+oz+/GeC4jORgXFezU2emhMu6elofI/Q3OadnIFKgmedaeLXuGR
         rtKw==
X-Forwarded-Encrypted: i=1; AL+hErEy4TyzzH2obAMw3YUb4Ndi66JBAh9UVZzT7QJz1/6dG23g+9QwGILd4QHg8M+58zNkSxhBAe6yPKqf@vger.kernel.org
X-Gm-Message-State: APuU4Z+Zqg2FysDQusmecFKBsCFP5l7CrGw4nWwOkB9wk+Jb5/tNzgJA
	vcRI6dXgF36hZWQT0avTyiPL8KJfQ+MlcjGSTmy4KupdAgKyFgOvE6DNwiPnWckAKLN719mUCQn
	mdEExDPULYJ2U6oCejCnBldrQ0BrRfZfcm4QWpcXTI79/XGwP7WsPexGVwCtvN7go
X-Gm-Gg: AZFdTZf/YlnrvIN6cXBSftlzHesgfjtK/6AYfLilB3XWrDRPhslrbWj7AQwNMoXthH0
	uL5SQFJT8+roDnKijnXWF2zEq5kniEEfTZaaMUG5zd/bJRC6E19+BGHHI+OB0FI4jLh6Lqqxazt
	KsTGgO/L56pgLH7c+rEVyqpcn9xOSlZvchWWnC/BCvY4VitGwFYXZz4i+RUY8keNRqIUCD1WLNQ
	Zs3ZUgJBJh3TC7cln9dDgD6LjPDWirR/iaTceGmMyVVcID/YzG8le2oMuPN6vfJllosOxkQPUwN
	qethi9C7u5dbp1Hk09qvkBXOozfO7QH7nbAYZAoI6pFm7ALi37huC+oODM5DT20+OHvYDZOL6CK
	AiIX8YJEJDmyWpOqIP7PKqExx78TAyg5NCRyuJCTNIxvim7wCgvJyk+kRnc1cZ/+2CdJULHE=
X-Received: by 2002:ac8:7153:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55ea6bc2639mr141091501cf.5.1797251839244;
        Mon, 14 Dec 2026 04:37:19 -0800 (PST)
X-Received: by 2002:ac8:7153:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55ea6bc2639mr141090951cf.5.1797251838603;
        Mon, 14 Dec 2026 04:37:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff244bsm1272565e87.78.2026.12.14.04.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:37:16 -0800 (PST)
Message-ID: <5d8b0543-9de8-41cf-97b5-430a4d2697f8@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:37:13 +0100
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
Subject: Re: [PATCH 00/14] arm64: dts: qcom: Fix fastrpc compute-cb unit
 addresses and reg values
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: oFB3Y6Q_Fj995DI4Ame6mD2VxBMULqa3
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe300 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=rBYm7k62hI4qCaZNjh4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: oFB3Y6Q_Fj995DI4Ame6mD2VxBMULqa3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX1yKPIcyeaFgV
 hTN5Okt+6QumUvasJFZKGf6krPjFcOOwdUQvVTbImVuV5iHGPjbOMKxnQQKCiwoVFL7S0W64lxO
 mZ48bWgc4e8JTKls/vuvoNVrIDO/FEi3nom7cpW3ANKJUldymrMGlvnYtQa8a80Je7CyuSMoQ0+
 cMvbwrvwOCZp2/38N9V3Ek7ztij22J8Ju58yFko+wuVVHjz4SajuP8XAKDZYg46yirZ/Z85e+d5
 ZH47EJ4bRwElpgczk67a5cdFMjSZUAnTJUFNvS58dsQOsCbbJe4m2dg0OvsspZeb3tSVIOysSYK
 VcP3239yNNeHgvLIilZAozeZnF+eVqXpTpZSTtQB9/cVHBcwCYbp8Tly401oqEWrK61mV3tg1EX
 IUsiNICFHc3OoUBeIpjiO43czJ46LVM7ai0jjLcoteIWwFq/FPMXCpG/s4Y6+cPklVR/FNacxkV
 oPbG5WIwQLushAGfP5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXz4WU39yC+TaW
 L3dS6FhDh3RL0KyO+zXkSbbBnWhQDkGgHRNLAuJYRNrCGHqAONOCK411IXa8Mhvxtv580b5w9Cx
 Qhi2+fFEws9nCdYkfwVh5Q5OFKlgiLE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 12/13/26 8:54 AM, Shawn Guo wrote:
> The fastrpc driver uses the reg value of a compute-cb node as the session
> SID. That value must match the context bank encoded in the low bits of the
> node's IOMMU stream ID. Devicetree unit addresses are hexadecimal, so they
> must also match reg written in hex. Many Qualcomm SoC dtsi files get this
> wrong for context banks 10 and above, as Ekansh pointed out in review of the
> Nord ADSP1/2 series [1].

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

thanks!

Konrad
