Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300260;
	b=cNO+ZTyXvAYB505mLb4VgSUguzRC1XpQOi6ghcHlB7H6ir0xvyDaNlx38Hy3aYD2Bpl2
	 GapZbOXPaZWjCWDLINowt9OF6lO/UdYNEDWZmI0h4dxEjks9VfPrleKx0rgQRaJqhIdYj
	 YHQ+4RskWZM2vwaDT+XitRxRAZ2HtLvvZk4eL8VgjSj0Ye+4Kac92eqOY7ybZ/wSuOcmJ
	 xOj/rba64xIXESA43a6F/RfIMwl07xguBYAN6iBcTiANDToUEQxSteiEWkoK+HW9+LjRg
	 SGYwm5oW7UuILw/ly8pruOCjK7j2Lq1zomXo1MzTFCVzVLykQ7BmItHjrQlNql5uSrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
	b=V9KEXLpBWLQOCV/RIYr6U3XFf2uLO9Z1LJKRlZs/ur9nkiKNnz4mQfkRBU9+UqYISEHS
	 mPoFHcCiJk9oQKaSyyOZQxBi2UaxXkmHuN/VrG/0Ag8brRpLee2cUcCx1/JKogtG51i9E
	 MJ5tyj07QiJzE7LOXM1Pt3S9QOGRv1b6Snpz9M6CBOV3rvoCYUdFaj+TO6dBocwQD5Ur1
	 LYcgX0UmUWqbnTr20MHdcL9S1lYj4vpONqj/2yqyvMzl0UHq7APkyPgnilLD3VBwVG8qP
	 24Han3v3wodheGUz270l8aZcdhBXXHdeuRuko1qAo2n4FDuEhW6wOBTxDCizsiVo58w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aX2kHIUK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DLxu0ZMK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBB9606A681
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBB9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aX2kHIUK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DLxu0ZMK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG9Nr346340
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=; b=aX2kHIUKChb27RYl
	LkEu7aGF7uYd7MjpwRJPheO0WlKjRNGMNiNLjCM8vkK6eIBpYt3XzExhrWBw5JR9
	+yhTc8Y8ATPEXhDdVT29pZBWT1e4XqctYBmKr6fzKOpC5aib0tKVrPsKCMXKGGGM
	XA9xpCai+LZ6nw3Kffaw7ZrE97lhVGetNZWcdWFOT0be4X0xGKFMXB0CQUYDOPMr
	P0/flvExvO6FU8sFyPoEAyVp3jz2gt3Bnral3Cw8eBzIdrsF7mw6hT5idIWtbaJa
	iLtbMrjYRQ1ltBJSENSdy8dUsPaW53XDAChX+4evbpMOfkqrnQyyoo6gffedIMtD
	vLYxCw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhkce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:17:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9460411fce4so103360385a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300258; x=1796905058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
        b=DLxu0ZMKMstbkBiyHG02BH88PVK3NJUhIOzwp177DOd9MKTA3uJ1PHb5k+mDOFj7Uy
         g1DdynchXkVmr77Lli4a7rp4Lr6cuWug7ELeODQ6s7pm9iokdw4goBwGfwx9CHccrXyG
         FozrG+NjrGdl3vHmDDC+QfIkHJkCIoCSG1r/bbxelcWuUjrE42BofokOajZcJ1jz+qnI
         dOp5EVrBwsZhMk1EdQnLQ1ul54WUecZbqbY/iPQSuxO5CyGsDi72AXJHfU7ukXfhyFlG
         X7N25enJFQ70ivY/igASBQ1BWbBa3+tW6xCJ5wu5WRjZPiUyW2KqURK0tzs2mUkNeJLw
         25pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300258; x=1796905058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
        b=NdfpO59N8PKE0MlZBshMiuJXAtkh9w73t4/z9xLvtKMFKgaahhiK8dFD0UmwEjM87V
         hc3gBUpH3pc47NzeZMoQRcWuQwxXN7jTH9QHaz3Wv1LqbdlGk7yTdsI1x7ScPC8JX1Zx
         YOotYhUQrfp5YB3l9CvXuUte40jtRd73Trc3fvePq0pZszycoIK2/qkh+vDPrDP1zr9G
         5M68PI9r0aKL7T2CUn29wbc8PfnkSuwfHMhTMdNjOF7uKyh7wfNo/XQ0xYjyqsiZghv7
         ahQrUiRjPlXAbGASMPJot87EwHYoRDMoFtcB+59GUb/YlXy9JZYAzxPA4U6QJSVODU8t
         Hdhw==
X-Forwarded-Encrypted: i=1; AL+hErEa5WLGzMTBkhHapfBGghcoRWOrzCu4c95le52kExB9f2/0PdKDXwvENN3a+2yRGowUhip+CDoF2UK9@vger.kernel.org
X-Gm-Message-State: APuU4Z+E4CK/VIOc4f7w8ul/TIR4CE3zFDIVPw3bzHEaVEiy8utzcxa+
	yqWHPlNyts4wfZz0qWpksERoYIR+EKMRuKq0eyXrP/ZFw9W8dBC6UyyBU5QLRp5v/+0RAHOK0q1
	v/yUQ0XWhTEykQr/vTzX7Enh90JrGGr3XMLVKZ0Diecz1NUBih2CmY8n006KZqjvB
X-Gm-Gg: AZFdTZcK9wbYnbg3HH/NM+sl/Z2bQSrzTNvNgK2Rk5x+8+3odASNrV3wW1twIl0uCC0
	PIbKdL8slbeSLvcsuHxSrzW0dKRfOMnsBtdj4b1sgyaYJOB1tY8sXLb19UVv9VzQUvgfrYsq7LS
	BzVKsAo4pCYYb64fz5R+je1tlU9J99NTlBvfGajpAOXtMKbPclTuniGs2KYSW0phQzt06yNzw5E
	se7wJXhITHaZCSmyjpiHuyZP6HW8tFy9hImtUeTEdtqCk9JI+LywX14EXHov1MkLVK9O03tumXl
	yne1uaZJtttSY8pzjtJQcgmbUIU8HuEHFVo9XI49QbI+VKJQIr8hPodCwDn5w/B0vINrSs3SYI1
	GUX4RsYJJCESGllgZBJPooIwgbpeOln3uOvxL/163xkh8dwEzh08XGu1G4j9eIzkBEFQI4w==
X-Received: by 2002:a05:620a:8f0c:b0:949:7642:6de7 with SMTP id af79cd13be357-94a745a86c5mr211295685a.2.1796300258435;
        Thu, 03 Dec 2026 04:17:38 -0800 (PST)
X-Received: by 2002:a05:620a:8f0c:b0:949:7642:6de7 with SMTP id af79cd13be357-94a745a86c5mr211291285a.2.1796300257889;
        Thu, 03 Dec 2026 04:17:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1430802266b.37.2026.12.03.04.17.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:17:37 -0800 (PST)
Message-ID: <bd15ee2a-8a50-4a2b-83c1-8fbfc45d4145@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:17:35 +0100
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
Subject: Re: [PATCH v2 2/3] arm64: dts: qcom: sc8180x: add IMEM node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-2-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-2-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX1JSs5QRGszTL
 2sWrQ1cRib2mZ0XRaqvopo0LrBxepQnRRV7y/WVN0YIHT/pvf3/IzBmAe7k4k5bJaECt7rr4UOl
 BmqPhGv/NXhjPvHegO8Hk/D0cMZR9nIlbNeEjZ+HkXlxFmGLRbAOuYxBX9oeNQ4Hy3X3Q9t/rdR
 On77yqZZMvl2Di4QetR8pbW9+HJrPbL7DYa7gDvvAjFlSxl1yflG9PXoTJnFTKrSPJ052jYWDVC
 KP4eC/sjA5JcKl/vI4PYAvheagwA24t3KQ1SIOGat3Pz6nC577KT3aFqUyVuM17b1teHHh7EWf0
 yCN/4lgCsEgg9cQYr66wSUu0hyYAZWYM6U2Gxuyqi7fuU7HAVKv5C4k/BdMk4LT5Ucdc20XbjSN
 MdjtAMsp7H4EIl1OVBUIJZqDJ2+mePbkZoCxBRJc+PrXKabO1wUfmBJy7otYlQ94V6484+qYKtU
 Xq3huCuCr4Dtbo+Ei6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXwamJoZ2jN7AS
 UcDDMsY4x6uHC/ukwUwfs1KmJdxwiTH+Bw2JoLK7k+EdBAILn327ywlcliX7jwsgxFdp1URb0re
 HuO8upFjXgjTbGEL0ksKzj85TgRP1fw=
X-Proofpoint-GUID: yGZeLpVcUYsBwoyiWfzLqWyvTU5fyA5o
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b115de3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xEwACXjXRqJ6zTgxJ7MA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: yGZeLpVcUYsBwoyiWfzLqWyvTU5fyA5o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the SC8180X IMEM SRAM node (sram@14680000) and describe the 8 KiB
> IPA modem tables region (0x146bd000) as a child slice so IPA can map
> it via the devicetree sram phandle.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
