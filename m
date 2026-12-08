Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720546;
	b=X67wYpw2NOWKknHsP/l2SuESdIrCMngiIuoLx7zD+MZjGmXvbsbgvaFZA+NlKZ7f/QFf
	 MUWFQTHDq6u6WRulWbuw1are4iWvDh8Bp60KiJaYH/tmAUGPsPOlw4UlYJdyBLIgBfBII
	 FZWXwkYGs/MkTZD2yUjFd7mS/ct4CFN5IeHoXlCAXoyz3P3yvH9NfWZxmp0zGPRJs+H8M
	 46ciIzFnqfe6ZzAANoHzbJC63eGqZgNnxDN0FmV+O4Gt9fySTc88YDkpQFbC9J8C5j/Hm
	 6Fb4aVaJlxVp34tmOyK7alkBBnMQS7MWDn1UJftJBkfp6ZS/U4Lfn5zBYMirDuJNmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
	b=wVC6C7OTez6DdxALC+VEm8gCR/6aS9FGXLAuvDW9KaozobG9LLVOLy3+CfsOQRbvyYh6
	 C/mWALLv1jmxfHTlK+Ahm+NHgxIoRGvvZEBIB8T4B0KuTKcJuB4BrAfeUS5WFkldASlOm
	 EDXJXUdOMY9hmrafMfAML1H9DOzY6ifVoTBIEGQmiCP8uhCsFmVzdc86ocb93leLc4iDB
	 CF0+kU33HTFzT9S/fRVbuodnzHllVKWmRxS4pxliLNk6tX7/Siz/O+fg41iNHDrUlWSsT
	 oO2NgWlJBH5QxDB9/vQHTRIRvxCWtdXg+AB4+7zfoCX3euyY/VIHjkvv2tV5kx7LBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIisFuBb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vyxk5mt3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D840606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D840606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIisFuBb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vyxk5mt3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886n5L1745521
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 09:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=; b=mIisFuBbnnRUEHv4
	jNUuhGPBgC7YQLsMNvWELqKbfozTW2Coon1K6WyksTg2eepc1PzuclSC53FuWVET
	GvAhavqA4NN6oDQsNsaaQdQbPbwaRvlbRl2Zn1lbGe/firEVM5NOsMO2vS/0VCln
	E1e3HwsqBQHuy0UX71m2fKP9IBZSIdHaWGZmbILiHvovs6R1vg800JzflLVZOioN
	WnMLqWIuLf17mj3V3ASf433SNth0b6AXF3bk/UI4WQpcPyUXSepVMQzDI7/YFG+B
	B8qQ7jPB3yThZVd2xgX1DmuS3dJAEp9/ofGp2N1+VojEwBZYCONXU0nfXf8ogPZp
	FWyohA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er6vc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:02:12 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99081ea787eso385250241.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720532; x=1797325332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
        b=Vyxk5mt3bwz4Qw5s9tQ9+dOk2xpbo9Cf6Mjfj45afbd+Qw4FR0wFYBdK186BzxehyG
         mdUmvBUkz0dOpMpuG9As7cm+lARI55j/QlVmDR7dxY1Rgy0tSqyvR65pQ9bfiguzpW6B
         zQbvrCF5lOvsgADiTpQkrOxbo7tYbQ1aTVLq8MxdllHD4SzD5tEnlrm8iRppqyJgG9zP
         kPnp8nHhae9v9PWiMRGlQ8CG2mbLrvMP9DOmKAdaXFjZdkdr/iqamqJllaHRCl8dNKE5
         4R4pRIfEnbzMAhhW9CtiEFJ36gMFVsNkQrx9nesUCNoVqQpJoGei/Y06YkkS+zRcCsIS
         DNRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720532; x=1797325332;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
        b=zMKbHqB2d66t++WvPYUobLSAGbXXTrd9P5MqYjEBuOhyQDbu4ebxl3ud1I6dKHPrJP
         7LMq83Dn7SnIVlv11xLWQzu/42nqPj/pVqFATpVTjc+6tTST6HgMRY7nHbuTpxxOUslA
         QKAbiOf60kc3XX/ZecXnk4ABb9YLmj5JgSmL9EKE0NHhu4o8UMssiPnOSZUnR4LD0/rQ
         3Y35JWmebMu/qPX+0gLmgIkH6/K8HSEEm/czcv0u/FyJsiz7WvathOqTGnJY+IoJXt1U
         VZUcf9wgwvLIak6gepfYCIoQ6MGYDw5/dIN4Y38LMDlQEmjWFHxeHkZwxc3WPoFk5Hx7
         kmdw==
X-Forwarded-Encrypted: i=1; AL+hErGPytK1liqb6WCA8z8ffJVVswilIfB9IHolo7MzlnqTFLBaNDAvOyepUvIscfq5hUq+qLb7pGqTC0V4@vger.kernel.org
X-Gm-Message-State: AB4q+uGGJPdpwBC6dqc2HuPY5JX08dJOozyYnEHF0NByV+2hkMnA7fm9
	SYz+degKwmuqNNI9yaTUgc6ygc027zYnh4zvv+AklPHxqjmTUGuIzBAz9e9TkdRXaCft/qXvCX4
	b3WqWZr1UGJbKqPwlgxkJ/o1F5hEsz2apjei6o0xQqN+EIeVP0ag6W8SjX+L20Tnw
X-Gm-Gg: AZFdTZf8Gz3gmPBOilkWUS01jKNcUKTvDoUOoEVi4gbl00lH/bhi5MxSV4VqhgfFPUn
	QSu1b8Sxv4A2fWL8rjTZHAwMvIbylF9TQkqDhp+XWjA3/vASMA2zWUZbh7wBAbW2Z654SoxiRGL
	X1+KwaBhGrPuWWSbwDHEP9m19tzgOpODKXfD0lCqLq+OHfCHw87yovKNFAv5wTBG1cMbF0T11JE
	MBzXa1Q9gZ79d3Too1hGYanAuGQ7Busph3GIMTRbET5G4BLc8j3HsuvUff21TpbqqnSsL6D+hKP
	2SymCCjYh51tA2o5R7gfFZDzTlGdYwgZ2p+bONETEzYZJw/EN47nSJAI4D8RsVXmAtXMZkbw52m
	8TI3BRJFt4u+Hpv4E8R6xJXSKAby4XOrhS9yTiTEeXExMyzJvXH8MwR8FiK8ZX+XIlY5QEhPEkq
	IuCy63BGlj9nG1VTPvE3JBCSKr3IeqkvQ1Ynki9PGu/iwT6DvBX5gunuq+UBqZVw==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr11828425137.25.1796720532010;
        Tue, 08 Dec 2026 01:02:12 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr11828394137.25.1796720531513;
        Tue, 08 Dec 2026 01:02:11 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm31383348f8f.47.2026.12.08.01.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:02:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Sean Parker <sean.parker@viasat.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Stanislav Zaikin <zstaseg@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Iskren Chernev <me@iskren.info>,
        Abel Vesa <abelvesa@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: (subset) [PATCH v2 00/11] pinctrl: qcom: fix and extend egpio support
Date: Tue,  8 Dec 2026 10:02:08 +0100
Message-ID: <179672052617.7429.6230989008824511915.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
References: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: qy9dHERZx9JCR0YuUEto4Wdm_dnGw43p
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c794 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=3FmSG_DaQpiI3iZ1DfoA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX70MUJsqrZjUc
 FjVe/ooImINSZ6iHihdBkH6FYQGmGE7zljF15XboJmvuawCCRDBXfIJH7jnCASPK2NEjHPDwy1s
 93XNRKT2iFuAjWb+F0xVqmnNdLB7zxI=
X-Proofpoint-ORIG-GUID: qy9dHERZx9JCR0YuUEto4Wdm_dnGw43p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXztQ0ua/xH1Cd
 ef8HIU5tu6tcu9XaJe8qd4Sta3InLZYTh+zcq1j1MVgsF3cYgRAjZZxyPREBTPbqIWxYYnGVGwW
 3Tx1aFKKcTJmfxhDYXLqd3Kyc8afioM5UecFpv0v1Bxa/hJIbEwtW6CYMCh87z2xT7piqyjeG3y
 0xSKyCuRY/Nu0dWoW/ihcTc9xpA941J+8APHqRiO90G3rZQDXNzRInrIyf0PMfW3+5BwGxvunbE
 ew3Wom/BfdDo8zxs1rQDynQmnglXP+4iQqXulQgY7uUx5xYaoeWyA/rRAPt12bMaLxOAPOqYYgk
 hYLgjAkDjcravyUUmtQxRNk/o1BayEHAsIc229AXHjpaoRKzjpBbjRERCAobaBlLOfk7UyRdORi
 QVYYyllo0vHIFiAaNjeEZXeZ73qjMjW3tokbxck7k2GaX/17MvbtUjYslitRHkxQHGzjRgUXWLt
 qeBQEnpxqkQiCNktw6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030


On Thu, 26 Nov 2026 11:21:04 +0100, Bartosz Golaszewski wrote:
> Several Qualcomm TLMM drivers still register egpio as a strict function.
> On those SoCs, a pin muxed to egpio can't be requested as a GPIO. This
> series converts them to using MSM_GPIO_PIN_FUNCTION().
> 
> While at it: document egpio in the sm8250 and sm6115 bindings, and add
> the missing egpio function to sm8550 together with its binding.
> 
> [...]

Applied, thanks!

[08/11] dt-bindings: pinctrl: qcom,sm8250: add the egpio function
        https://git.kernel.org/brgl/c/f6c6ab375b98781120d5b249aae41c412ca584cc
[09/11] dt-bindings: pinctrl: qcom,sm6115-tlmm: add the egpio function
        https://git.kernel.org/brgl/c/a2da235569384a3def7dfdc46f2bf4d051fc8742
[10/11] dt-bindings: pinctrl: qcom,sm8550-tlmm: add the egpio function
        https://git.kernel.org/brgl/c/d792d1f087a1db45cf65acdc8af07058daa6d059
[11/11] pinctrl: qcom: sm8550: add the egpio function
        https://git.kernel.org/brgl/c/93662641ce6d504a32e5a2a6ca9def6d3d9296d0

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
