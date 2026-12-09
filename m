Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826952;
	b=d0B1o2zzJ4sRbtBhOd4qVJIaduxHOYGk2eba+rPZb9aFdjfxNPnYCHvg73+3eCRfkovy
	 WovXLGMBIRqTCuu+dcLt/RgOmqoTKcIiXcREaTa6Z7h6XSgdF3zknqXF7K7vTiTeHJh4/
	 QAkOjov9oxbVcnK9sDLnDZPKdjt8wvONlrJGWmyFN1MWytPwWO9137rFHcDaO6zBftMbt
	 dbeO8V07Z9PSCJ3aQJGzUOZmQAyFmmDPpEBBUmUaoWb2keqBnAX5Lc15b3iLN7y3ZJWEi
	 Cn2QQ217XH9960MZbhd/iSe0ZZFvHoIBFYAFmBRdWpQpKBeq70xBB0DYdLt/sAaJKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
	b=aQvUmeHpAxqCME3WF2iyRtwAD2HDf0x8Ef5p0AUxUI/BuTB8Qd4XE7EwAcWvnnSsfQVX
	 lkKUtXcE9zj2J/2PfNck8qB4jY4vfkUOwjbeQpIdhIpdYeu1ZCf9OU61W/RTDXyZWDqhr
	 +izwZbbNhVCrG8j85okpTuUNF3Hi3iwrL1e0DakIvz0PC6j9IQVw1FgP/Ui48WHCjmDR/
	 Z2NifdCxz9lXiBCFZsFFApyPKFG7quycZ4YCfg5JaJgF1mhEOJH75F91rMuM7y+jLcqhU
	 0gSplB9xweFulaZMqZ026MyB+vXDqS4RXhRKOeIaARicccm1H94k6E0ZBsV+3NykGeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXQDambz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBvRoC5w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F3A606A33B
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F3A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXQDambz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBvRoC5w
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRfS3665738
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:35:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=; b=OXQDambzoCNrulQP
	UWC8UWpwEnmWbq2X6whZo6+Qx8vFuexrsdZAkaPY6VSLil8whROz+EW3KXGmbKBE
	ORQVgexBWLmDWx67FqBxHqcnYAKE3Pd6oB2S4BSfYCTa6ReF5rv7JqqAvZj4KI7S
	ypB9q73R3YFE2wLwsYtsAeWT6ry8BXlxPSO2vMigdqwjWG1BobVNawgXVmCSopdL
	z6aalDg7Idgekms9XgZ6o36YSCCL1a9LNsjQe1Hjf50yOCjedqTdy+6dUb8N7kyB
	VVvgdKOUmBMXyOv88Lz/DuU40+QzqHQRe9ofOjNN0IqnfS2wbhP1YhPXAbr8GKm/
	IJ3W9A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab2s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:35:49 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c13273dso17704621cf.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826949; x=1797431749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
        b=kBvRoC5wcWFULcqnSjcbnhmfKkw5eOTPoVD/11Lj1ZIs57Ayl783Iewz0Ohvc+Y+a7
         T5J+j38S4QMNX1hDskoeBp/Ar5EuVcIAgweE2QGthtWDwFkaNckhs8ORSqMDgIA62oGO
         hWr6fvW4hJUHklo5F+9eu7CQDuqvULTcKKFh8FUxvBVze3QiU2CUei/U/h+ihaG98EmI
         B3xWGlaoKH0SWB+VmBLRs7Pwfj2GgPz29wA/3kcfXHKboqCiMs/pFUeH6Yb94/BB8icR
         M5bNx/tgjB2UINpAZIOiRieIUxa4+zAn+fSLdAkDtDA9TArL5LuTNxKyaWrlXqiiTzRl
         3G2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826949; x=1797431749;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
        b=1qWk3A6MfuER2dwQ/357s9tv34G83tyI1qmmp85Gm4vTLlnxCZsEmNGieEEcWrgrpR
         1ST+6tSc4Ix2x0GlNuy+RyDqSmfP2DyDGsO6A5QRnJbMt4C+Gj5B8MpSeAx9SmuxugwK
         /ztJK1Yq+rE6+it6LR4Rvr3gwggxezBUcMf3bEF0g7w3Zf61xdZM0eKu817OagHJ9NNo
         VcTcaoh1+BLXgSSnWzSByY0Bs1ijYQ0LIVdfvV4LSMpUCY7/DLlybEpK7GXgsft28TE5
         VhwMqd/XESjL9vgBEMokg2fqgsvrCtdd0033Q1YPNNW0Gv7s+6LVHU2KD6aLXyQ2QhK2
         seBg==
X-Forwarded-Encrypted: i=1; AL+hErGeapWd7toQBSB1ArWRNIsR0KIHaBEOwB2k51iisPnfrwokVwJMR3VNK5hxjthOyoAzWwA5E8Zuk9Hx@vger.kernel.org
X-Gm-Message-State: APuU4Z/yIPKtkcLyVpCa/j9ERRexENTpWlIP0XuC3+8SlpWbDxlrs0a3
	Yau9Vm82f0zfBBQ0mPzdfMDFLH3bBGciBElrKem9dcLy9I7ga5HAT8fhPbezAbFQZroUeGfWCka
	ZyNjMlHFMhtNrsxjjJdJm+EdhI1SxHWsF2+4huGhmMHnEV4hsI56ACpYfbgwyDuEr
X-Gm-Gg: AZFdTZeqa4hl59fclE3i7hvPX9uUCycT82zgoK7J5OYUKHKFv/kjUNZ2j87uU/8hNM8
	Stq/kjfUgSeu/k/+mlQ1ltkUOTkbXBq8k0zHmMpRV3AbYWb7sn6p1faaS24GbFbI3eQyool9p4I
	UJ8N1H0Vs0GnNW76Jp0fOvclwCUT9Tz9mkQ9kEKMKVsR/EolARtvauqLWkslyB6J3BjkBUHE/B8
	n9ODExSDsqk88eCy6SaJIzE8ryn/bsdy6ITyzsTg1gS8Ebr51blgLkf0f2YsiXyK+S6uN28DxWo
	c+2vxku83zJAOUF6cekAJ9QuMo4b4zVawwsL/dHzzZ6bz1FZCupZVPhAOo2vuZPG0dBUTCbPECU
	KlaHjQVAlZAFF9EFPzHtqa8/RLWaOtfN3E2xPJRpEW7rgBifDVvrxuI7sOiBZRflBvX+vQg13Al
	yEFeLeT3kFLSiOq3ddTo1mCzd7eDoVe66rV01Gv7c0vhrUWcBATO1CqJu4udT/SQ==
X-Received: by 2002:a05:622a:608f:b0:533:4346:57fe with SMTP id d75a77b69052e-55e7da78502mr36190111cf.58.1796826949126;
        Wed, 09 Dec 2026 06:35:49 -0800 (PST)
X-Received: by 2002:a05:622a:608f:b0:533:4346:57fe with SMTP id d75a77b69052e-55e7da78502mr36189321cf.58.1796826948552;
        Wed, 09 Dec 2026 06:35:48 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99986sm41933965e9.7.2026.12.09.06.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 0/8] pinctrl: qcom: Add gp_mn pin function for X1E80100, Hawi, Maili and Eliza
Date: Wed,  9 Dec 2026 15:35:45 +0100
Message-ID: <179682694214.66298.6194380425609299660.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196745 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=swNb32-jX_6jeETteQoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: SyxwsK_YBsxfLxvuxD8LUG5u_9ambaM9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXxPsaHW/r7Ded
 hmWe3AOoJ/Qa7z6DBprRmgSmIISobxkYdODY8VI36cpdpdJWVdIvXfUO2CrNRKqBwm7JKJ+PAmb
 zE95U//rYWUUkYjq7IywMoRvfYIUTlYK1hOG4y3F7y2b2BZUX2iR7zSveb8oXh7R6FgraLycWMQ
 GW7Gtw07XaVYTsOKwH9W64JneOXR0oW+Nj6KAGdN02fYkt7ryo/SgF02uwE55Q227ZyyUjtaBXM
 w4BlZpi8fMckm4CUHesL5rmAKokqTd0GkSuCnIzOYznFpiE0Iq8uSloGk7WC7ATGmnXhQGsBTa6
 XGMU7g3VUUi8UUaIZM9AJhqJch5sy6JtZSOgsxNqu2T8HhPwn9Z5SMwJntJ+HLGqygF7Q6j9NUZ
 /tdec7/GzVAZ9FzOTLXW62qJ2dZthfxMtAi2nqPF7Mdj/fS4xLUbrgA1wjBNf02IP3VSRUtpkIv
 /mwxw8Slp43AEQ8oujA==
X-Proofpoint-GUID: SyxwsK_YBsxfLxvuxD8LUG5u_9ambaM9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX7BStBqWSeTkz
 +TVCcEOC+Yn++wVbPAdrYswfsnyAiB5tFIWMBa/4J9/zKbi/mUUYgO9z+fSgIilaBoidHK8JdmG
 weiDZOIlJP0X3PpoYuxHPdk441oIazI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055


On Tue, 01 Dec 2026 22:53:20 +0530, Taniya Das wrote:
> The TLMM on these Qualcomm SoCs can route the GP M/N clock generator
> output to a GPIO through one of the pin's alternate mux functions. The
> function was not described, so the clock output could not be muxed out
> from device tree.
> 
> Add the gp_mn mux function to the TLMM driver and to the binding's list
> of valid functions for each SoC:
> 
> [...]

Applied, thanks!

[1/8] dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn function
      https://git.kernel.org/brgl/c/f204a049641d5ab9745b0f799e7a899a3229da05
[2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
      https://git.kernel.org/brgl/c/1d767cfaf4d7364ff4722c6c258cd87372ca4b64
[3/8] dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
      https://git.kernel.org/brgl/c/7613c5a65749e9bf5a457fab6980f9b92a8e5181
[4/8] pinctrl: qcom: hawi: Add gp_mn pin function
      https://git.kernel.org/brgl/c/619caf79a831b165da30540a931880cee207925f
[5/8] dt-bindings: pinctrl: qcom: maili: Add gp_mn function
      https://git.kernel.org/brgl/c/2ad76128d68711d440003ffd1d0c903d2801d593
[6/8] pinctrl: qcom: maili: Add gp_mn pin function
      https://git.kernel.org/brgl/c/5d01d6f62d4787df695fa5390faab71060c95abc
[7/8] dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
      https://git.kernel.org/brgl/c/acef0a52396ac361c32a5805157f297ddd9b690c
[8/8] pinctrl: qcom: eliza: Add gp_mn pin function
      https://git.kernel.org/brgl/c/222b28864db59ec3fd50a090c665e6200b675ad6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
