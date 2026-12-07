Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662890;
	b=hK4N9CN/OaVcOOXLv5hENJ5yyAIxJmeO06zeyHwxfc9EA6JShOQXxUI9V9L1Vfvqgf1e
	 6sbymI0j9XtQpGG0ls1JpuZeIRh3HRrJxPsJa9ebWfQMhAt7O9wgQ38VWHpMrQ64Rc/Ie
	 bhhOjqkHNQ+c3BWoV+wFO6c8JqeadeQGlwMrb2R7N5E0K+4qnzihhBelgVQ/awdAaKC0w
	 bR34lv0ASGY3NuoQgHdA2eHYlc+xB4+hErhfuBPVSErzY6QsDqWxco1zXI9RBV81JBuAc
	 eVJ1b+BkUD2yVxPgixsPJ9MABXCxqoAWd9UO+CloXpdQ26HOhAdh17EXBXybHjIghmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
	b=rPBG8SOw/OwF0DHZQMR27ZYVU5PvgOiW51ImVIYzt2dAuypr5mcH/p5zo7F1U43EWsFV
	 mWXllMUzZnbAkcYO2iJn0HH8xCc6Aw/DchnxtjnfXJzEczCwPbIgnu+tGXNwMPJVaOcU8
	 eIv02lCmGQlm/MIo6EQn0ohqCNSSvYbdc3XXoEBIB06oez87CtINNms2iaSewcs8wQKv/
	 IXxqOoyDGFLBQfpQWQlflVko0G/D+WPbZpAs3QjXuuYBphbbFXTT+KW28AmMjQrByE9Op
	 6bXBOzKnKPKJUtKxbW/AMy0lHDOcyrXWVyUnoEcKAoESvbRwN70LSuNjd6Ioh0G0Hqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eeVj77JR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdExAU2B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130D3606A332
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130D3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eeVj77JR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdExAU2B
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV5JR405727
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 17:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=; b=eeVj77JRzJB9318L
	bcDFzKEid0misgdeLlTc/MsVhB/X0loLj880xSSVAQD+CpjuLGe9GfGpIvqCj85u
	ECsSEtcIgKzn3Sxkxp90xJHbnGnYwHXMx/a6Ao5eDA5mqJDU9JfQYCqjRS8d1vLG
	N52wbmrIMG1UnO3dagEsjuzSayGgCnl4dB5MR5I/zm6ASy2cGRfoLVvM6CUMgB9Z
	0DcYtSq850Bf022e/s6yiu+DtSd4aNOEMhPOHm0RVYHbpi5H4yL2KXj/ZMgyaVkX
	5Pv39bqu3NKJQchz5C/l8uScXy3NwxiKToHCSNkT9Ep7uaibRLk2W8aXMA65+w+F
	OpOwqQ==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew9enc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 17:01:27 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574524df347so850801b6e.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662887; x=1797267687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=cdExAU2BgXHPzz+wLde6ZByjwXQ4nRcbH0L4Jzni572yf+KSTbsek5egtzuPKJVPDT
         JupS4lw3lvbb6Ro2fAWMW47NzC8nznZDp2LuMtzEltXwfThUCmSkSPiVmJx/xY0BcxeI
         FAU/NtPtjy0u/VZCf9ygwskEQFI7iM1MQMYDH/728KkfkNTyVtNG+NEB5bNr6BB05+5p
         HXXDhF1AkiIaMvg5PxnEIZGTDvfw7HvS2O8N9K2jORdLoq3n4XoNu16jmuvO95aJJCjd
         C6Fe5FVaB70S2TeQV4uWRDbrxksmkiYpzLAkQBGeeqj65iYNBRYhcrtLgEpp4HLaqOHb
         R5Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662887; x=1797267687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=LOTaMu3WL5vTP+9GUCUIIN1wUz9GumwB3Dlg4epyBlSZgZIkUMw0ZFiCfk8tC9FCut
         0VwnEBZy/XlojEo/el9KEcAsmvUGGm1xdiA2yl2Risr/0JDfB1x/p9eoDwTkAmlwy7ga
         8WUju//v8nJsG0gOB82bKuS/rnTKm10HwChytQWNTVaCsbG1sK5klR2uuNtpTKZDrybk
         gIj2k440ap8CnnIttW6aUp6nDMQGquiEYMwCybMndUYqwnvx6asZqVU+h1AoTEJ5kTE2
         Ae165QEUarrOMKOv53nQuD2kSWUtPjuNxZuc8I3gbCpRsQjwhSyV8uA5TfjkVqzlyYBF
         HUPg==
X-Forwarded-Encrypted: i=1; AL+hErHPAb+EgOZlaGgV9/hFyXKoMwHvoKhW/104yiM8Mz3CMOTjEedfLojlSMMmQuUIMuqPGXGgO/QPdAfR@vger.kernel.org
X-Gm-Message-State: APuU4Z93TG9c4NH+KiFshIpApzjk7qj1vhUY9k4J3LfHFUoSMUkFfLoa
	NUW6Nq88wdJ6USnF3Iv29nW3+uf0eMlVsZbY71i8y2tdGPlu5+3QILhfip1X69Xv/B5liNYLizB
	hb8zLdQx75PbauOpNxjnXPImPEjag4VFmh+Ez9rXRkRjxY2+mpkI06JlKKEYvI3Ns
X-Gm-Gg: AZFdTZfDIJL5x9861toVP+RXWFohGSgl6oLTDHMolnNLnL3ttbgcQts4qwnQmC6pGzM
	sgZhz5GMfPUhS0dITEDzNpFNr7rfBPlim9hc2F2YJDSbm0x2ogi+t/blA14WObwYo+shKJRRtei
	TaLWidO8/mxEuR1jjeEVLg0J3lrmJwF8xbfnyHFAxRC4YMQ/RIGBKPonPLCP2uE8+Xu1NuCDcvJ
	ykv2n8nrzWobdYIhMRUjHAfMdeIb53/FLZvftY35QwRgtMPduBhwH2et/PbORmt3wr+Jf3LvKsw
	4/CcQQkKKmtIbsj1v9MwT2684evyZolnOOnmjesdaagttdolss82UYeds/wpPIso9TjG+NOTTE5
	4xuJDFPkQYoF0pGyhaKbE9qJWQBz2j/BX4uuAakKohe253aZnLqzXtoghgGzSEnn5SA/uHA==
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191521b6e.4.1796662886853;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191389b6e.4.1796662886081;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4a07sm2982516a12.1.2026.12.07.09.01.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:01:24 -0800 (PST)
Message-ID: <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:01:18 +0100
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
Subject: Re: [PATCH RFC DNM 08/15] thunderbolt: nhi: Add pre_switch_suspend
 hook
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>
 <20261201074132.GS953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074132.GS953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX2xshrwL/M/V+
 6Iuq1HAwS/PdWL3AnfC29GSuKohYf8kQawCQShtGDZISmlxMJahJDHTHivoePVIe5UkBbOv6Jt3
 mHz+gNus3FcNVrvo0sxgJ68u/181YYDwRYZ2TOCFgRSpRKgpWpJy06VVZFjeNhFH62UJhSKbXjz
 9Ka0k2aqaGlrldIQuPMN4+ryfvODuz2+7eUotgAxxfS85WHI2voUTZLPzWZHNPI4jcJbgoL1jmR
 RrzPgPo5kOkaEDogs8vWccv5veLhohJ9KCpPk0rHBeR2ktjmPZ49hlGiQdv0NDTrKCHzg73uYRM
 wjM3sx7Vv13621fguPlViUcGw5KBm/WrW2pn//Q/nwlYMwONGP7bsOzzrL8rtO4MiBPe2Tx31Wz
 7uMK6aiRCal5YJ1nex9MOrHu/74k/4VxgGWzlkBT3HTMF9VOJRisNKxNEfgXjcwuZL99DayGyOP
 +CEVboo2LObKEJqkh2Q==
X-Proofpoint-ORIG-GUID: 9Fxds0vUIiThjocS3_RtHfpKfbBcyuiP
X-Proofpoint-GUID: 9Fxds0vUIiThjocS3_RtHfpKfbBcyuiP
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16e667 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=huGu2ohtBsDwyC7offUA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX1LtPFs9GQsta
 ilEXm7NNd8EBflt3EJ+PRhEBTyaaI9Vu9BdHguTsEacc5mphi7Pm0pa2h+voLMtA/eOCt07fDD8
 SWG6P60+yoaDSOerj27CXDZ8hf4uw4Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

On 12/1/26 8:41 AM, Mika Westerberg wrote:
> On Tue, Nov 24, 2026 at 09:01:37PM +0100, Konrad Dybcio wrote:
>> The Qualcomm router firmware requires a three-way handshake during its
>> suspend routines as the OS writes the SLP bit to a connected device.
>>
>> Add a hook right beforehand to allow synchronizing right as it happens.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>>  drivers/thunderbolt/nhi.h    | 2 ++
>>  drivers/thunderbolt/switch.c | 4 ++++
>>  2 files changed, 6 insertions(+)
>>
>> diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
>> index 71f750451aacae6ca2f8cb37bd8ae7fc5a029818..9bafb84cf60adbdee1f1f083732719e951b88c20 100644
>> --- a/drivers/thunderbolt/nhi.h
>> +++ b/drivers/thunderbolt/nhi.h
>> @@ -53,6 +53,7 @@ extern const struct dev_pm_ops nhi_pm_ops;
>>   * @release_ring_irq: NHI specific interrupt release hook
>>   * @is_present: Whether the device is currently present on the parent bus
>>   * @init_interrupts: NHI specific interrupt initialization hook
>> + * @post_switch_suspend: NHI specific hook to call before suspending a switch
> 
> pre?

Yeah ofc

> Also the tb_nhi_ops starts to look like a collection of random hooks. I
> would really like there to be some logic in it rather that let's put there
> everything.

I think that's what every 'ops' struct trends toward, in general.
In this case it's vaguely "a set of function pointers that the
NHI driver can provide" and I think it doesn't diverge much as
compared to other function tables across "<protocol name>
controller driver" in the kernel

[...]

>> --- a/drivers/thunderbolt/switch.c
>> +++ b/drivers/thunderbolt/switch.c
>> @@ -3660,6 +3660,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)
>>   */
>>  void tb_switch_suspend(struct tb_switch *sw, bool runtime)
>>  {
>> +	struct tb_nhi *nhi = sw->tb->nhi;
> 
> USB4 side should not call into the NHI like this.

This was my immediate idea for how to synchronize this. There's
already a couple other functions (nvm_authenticate(),
tb_switch_add_dma_port()) that do it for the exact same reason,
to get the ops pointer and perform some NHI-specific action
immediately preceding/following some event

Konrad
