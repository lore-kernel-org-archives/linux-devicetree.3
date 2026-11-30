Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033802;
	b=TM5IqOpRMudOIEyoroqSsyTqoOEhxs4oL74zGNhI+qrtroEbv+pHLBiToM8CO93zstOC
	 zsrwi+2roZJc7jmwtmL/0P613ybDLduHCKXKZ8hClGnlsnQkF9Ptglpy/BN/l6DClartY
	 lim6OzeiYpItwo6yFpNIe1S5xMmt281n4f7ODap81eIXuViMtSL969GHHyJD2k0AJuwxb
	 XOMyC4YqP+cd4NmOcmutixYI5nlF7Dbwm1+1NNdVQWPpj7x1YrTTPvSwuLCct7/oxcJkR
	 ItAZERFd1HBAhUsOcF+hFeWUR4+PDpxGv9bvYFZ5x76ujtDbfx9D8OiwZlLuSv8ly9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
	b=W0YJWauqpDEmMcFheq2XMMwY6DcBr0d5DGaVSuckM2lVrkTIphgMeK78uLfyuVJb68SX
	 LFXKQbpGU9ocN36oZKqghO2n7s2aL6dqjMQoClrl+T71LDRzDOzzAwGX08PVsVi+VCVmc
	 60J2GGocpiBxOAswWGwv1+RPGrLKtVS9zuqNduYR5b/S6nejlFCj+3XXI84WnhBMXB59X
	 UG0r+Hzi4+PqTqPDBjRHjtUHIfUuHjRtgJ0S2GVFJExQ8gellWcVhSDTmx5Pv4MsYYYoT
	 dypwDMGNG9glEgnO41mzSFxW7mdqQOIEtRfUFJkoelKltpmvv0/v2uHnn9ydUv07D9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZyh9DyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCV9Heda;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8856606A332
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8856606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZyh9DyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCV9Heda
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3o071431454
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=; b=pZyh9DyS5LWz/7zV
	cDCNa4SkbFxT09h+qmXsOJRSbQHdZBDcGEz8M5CsUqAwujri6vLoAu0aINZjycAJ
	3GZgbLD7vBpCQwlHBO1T5IdD0/j6gNf90OIsaObE5eOTjptlhX+VatKQdLRMTqpa
	InXLoTvj868E4kEGcwP0LmfwDuvgyCmeQZoyyU5XC8tFByExHmZSg4p2Ogy+xNdr
	8brZlkIsFkB+i+IXjjIP6fE9af06OrGGLAwJuTp5CjwGckbk8rFSJfZBjEvFwtdQ
	04noSwfllpCo36I9DXp6wKFX5xJSkolPSbP1BluMPi6HRofl/avbXh9GiY2v2nDD
	cLZB7g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr1ft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:16:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-945e8a244bfso101654385a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033800; x=1796638600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
        b=CCV9HedaTawNsonKONorzzPvMBOl7xuy5aNLuzTcyubUF4G2S2gKj0Is3Iq5g7nrWf
         /jdEmasHV5Tqu3fgimM9naFWohUdnUUUj5s1JmEPkpnCKhjn/lW30GQ2j/x1jnubDz5N
         tGGJg0Vxp5IVHs7Gdop5PRoBYMOMiNhSnxTUk76G+LE+sqgyLPS0umyfj9TAW0jIjBMH
         0MMvTo9+p2UjB+ITFWQodld6TxV2jQEi2kyZbFu1CjNGL1sfkdozHSbmj10tkjKlYqWd
         fB9rm9q2U8Wo97DxyVioKXJIf0bEKi3Gy+W9kXiF1ynfAbzMmmAEbQ1ea4myUtMI/n4Z
         4GcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033800; x=1796638600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
        b=QofEyx5hOEkoUY3XMoRxZFiOPH9QKE4mI7ooP49MPWsY1ee3RLHEIRs1VoBMQiHc9u
         8XvEPaiGPOz0U/rhNCY6hf2gUuLn68XQY7YgB5IRQPDyZKKrX4oLm/wzeEyik3qEE+U+
         kmUTXd0wF/3gf+FktfJ1gSpepZL1EGKUYV+F9h/jxytT8JabPVq9MvnXvGPvJOgFEW5v
         hX1bOBT9GSut2jhDi7btcop1dNtGo9BkTW2XLOg/SwDJiRxVOksyRWkP4hpWVSNfLMRy
         4Dv1ZaQCNMDFrqJGe2vV3ZT2FETT0IMkEsyxRskQqjCrQCuD18E8J9fLuCwzFETrAx1v
         vy4A==
X-Forwarded-Encrypted: i=1; AL+hErGNR6JRT72iye8SXE6Eg+Q0ojlcX8c5AvLnc6lB/Kk1TqISKiTJb74tekMRp6YnlD/nkHkptiKwyVxm@vger.kernel.org
X-Gm-Message-State: APuU4Z8nZ8/Zboendo95uoAP7vhGwK8HUoDc6k1N+F3l0aucYxF+5m1/
	EIc8oSdmM8at1r34dwl+ZhV4bSh80bOEKawzUMx4ZVaBGsyFYb8QYgVypJyFxqBRPe/vl9D/N4f
	bU1gexEIlmpLsaHeeoRUBiBBkK6uwMaPujZ0QhBjJT2EszFXVXUSxjvFG+5XEy1yGLJfSZss0
X-Gm-Gg: AZFdTZepOMO9qVmdIVPO3r4Co/IDIiJ08Wp3dLdaUltbpjLv8JQfXeTuewmkX+iSMLQ
	BOTj+zInX/RmBfnyHOK6mHX7UbdIYfeUI7qpispE+JbuOR940W4IApQwRCRdeI+Fr0DrYzEuL3b
	3tpJIc4+WooR2Zt9Zv1PJzXcNGEk2rtBDUKiK3X5U1cQq+qCZsOnQJeIpdsJrgTYks0RS/XR2BD
	WuLHwkHTtTaszs250flYMB4TajICBEmeZrslgctamTK46kueOlES+U8vWMtAAMYVkrfXlUl/XBX
	U3y4dZY69GHnyhaeoNA5D/R8qp3YT7Pc26B5C3FXaKOrmIfclEpC+jANkP7iDtk2qvXSUgYw/WI
	DYBoRbV2fu9K+edMz3Y/Kpv3Dco0zWagldklnJu9QwKB99zmMcGdRcUPtHFoE0d1l0a7J8Is=
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5963027985a.4.1796033799973;
        Mon, 30 Nov 2026 02:16:39 -0800 (PST)
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5963024485a.4.1796033799543;
        Mon, 30 Nov 2026 02:16:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1196679766b.9.2026.11.30.02.16.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:16:38 -0800 (PST)
Message-ID: <138f4a0e-b5ff-4f19-bff1-9d33c57a734f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:16:36 +0100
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
Subject: Re: [PATCH v2 2/4] phy: qcom: qmp-pcie: Add qref and refgen regulator
 vote for QCS8300 and SA8775p PHY
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        peter.chen@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20260916102023.2054761-1-ziyue.zhang@oss.qualcomm.com>
 <20260916102023.2054761-3-ziyue.zhang@oss.qualcomm.com>
 <ded7f87c-74d5-423f-acd9-efa83a472c2b@oss.qualcomm.com>
 <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bfadxo07WgnMaNJ9zLV01NIGbQv2is3L
X-Proofpoint-GUID: bfadxo07WgnMaNJ9zLV01NIGbQv2is3L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyxe7dPM17U2T
 wt7gtcwbk3VJZLVsARxoiVJ3e2G9rVD9U0MWbfM1+esDtqDXEPEAXvn3tpvvo/XrKZXUs3wBmps
 PqUlR5rfoaQnzesB4l5SfFvzD0DE5ZiUNQPlsYhSGA941awtRwuIZuAY9cqqTB+okHaGilJyVxf
 70nevFYHXQ6AWhcpWCf6YtzLjoATBqnJp9kXv9hx5Rz54hJhrVgdXbDkLmBl8VqsFW1pJYyWg2Y
 iipEX80jyjJBwk3c9LJF2CNolC9Q+61YOizcr9Akrs4iJL8bf61q5gqIgsSACwiXEfnpVh2xYdt
 bHly5p9kTLNc80lee6fnwqCf7wZU7CbjlI6ePftasdjRQ+ix0YkRWqUO7CCzOaWNodwPlodTfv5
 C2BZXxsXEfnmtMY34wTMJ99nvdmTI6RE7UMNTIXb3EyPEdsKub9w+bKI00cocpR0sDRsXcmhDYK
 Z8KBxbcRL3H9XeXE5Zg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX2cnBlkG3FxHU
 7uDgycMbhjKdsIZ41Whh8pENlqkTFu0/LVqljLLNAeHBOvX483PCjxuYZJDMgDdIbw6wLNhTbAH
 WTznOMbZM4fyh449DIxxHCMntw5mn6s=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d4d09 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=80wu_w2HJp7FPJEKWcwA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/17/26 8:03 AM, Qiang Yu wrote:
> On Wed, Oct 28, 2026 at 03:37:40PM +0100, Konrad Dybcio wrote:
>> On 9/16/26 12:20 PM, Ziyue Zhang wrote:
>>> Add a new sa8775p_qmp_phy_vreg_l that includes vdda-phy, vdda-pll,
>>> vdda-qref, vdda-refgen and refgen supplies, and use it for QCS8300
>>> and SA8775p PCIe PHY configurations. This avoids modifying
>>> sm8550_qmp_phy_vreg_l and breaking SM8550 and SM8650.
>>>
>>> These supplies were missing from the original driver, which was found
>>> to be the root cause of occasional system crashes observed on QCS8300
>>> and SA8775p platforms. Without voting for these supplies, the PCIe PHY
>>> lacks stable reference clock and voltage, so the PHY never becomes
>>> ready and initialization times out:
>>>
>>>   [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
>>>   [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110
>>>
>>> Note that due to a hardware issue, QREF actually depends on refgen3
>>> rather than refgen2 as documented; refgen3 is therefore voted manually
>>> via the refgen supply as a workaround.
>>>
>>> Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
>>> Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
>>> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
>>> ---
>>>  drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 16 ++++++++++------
>>>  1 file changed, 10 insertions(+), 6 deletions(-)
>>>
>>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> index da83358c97ea..ab81c6e584a8 100644
>>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> @@ -4094,6 +4094,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
>>>  	"vdda-phy", "vdda-pll", "vdda-qref",
>>>  };
>>>  
>>> +static const char * const sa8775p_qmp_phy_vreg_l[] = {
>>> +	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen", "refgen",
>>> +};
>>
>> I think we could grab them unconditionally, as QREF/REFGEN appears
>> on most/all SoCs (perhaps with regulator_optional_get so that we
>> defer the correctness of this to dt-bindings for any specific
>> platform)
>>
> Do you want to add "vdda-refgen0p9", "vdda-refgen1p2", "refgen" in
> sm8550_qmp_phy_vreg_l?
> 
> What about this patch that adds "vdda-refgen0p9", "vdda-refgen1p2" for
> glymur, https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-2-ba508fc6ab40@oss.qualcomm.com/
> Do I need to remove glymur_qmp_phy_vreg_l and add "vdda-refgen0p9",
> "vdda-refgen1p2" in sm8550_qmp_phy_vreg_l?

I think we can ultimately just have a single list. How that is
resolved depends on which patch gets pulled in first.

Konrad
