Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209548;
	b=0RnqqJnhiW61lZLRrrB9F2f2lydrFXE9XI7JDWWVtIpvaBF8Sa2em4nPTIiC8kpQIxHz
	 hNrSRs0aGFHTVKWURJTeLad1HUlYocGyZpytzTZzG+CvFkrfZgW6JDVS8sZmbF5K69sKv
	 UDP8MtExdCXQ+9zWszpZQDQ+OEeSjvIZn0i2CM0cNDGxv0WVzyza0GWzvMEhLm6WsTILW
	 gFNF9e7wMrkR8+yjj+hOkompTzNV0gzpEKVCCJ8sFLhwNAdmhrbzzu2BRVMLt66XE1VgV
	 sMbU1FUw6Kfxw0+l3vdkXr1bwPpz3SISIh12ETHyNWVRTA1vV9Fy0vhHdUJPSaOgifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=og3ajEJDRraIUanQ9jD1B1RqhZUkJkE1X/9yQj8tENk=;
	b=th99z2kzvkputtwfYX7mB/+vhcivL29rklNaEMP/0kQ2sQV0mDMU4UM3umNQBP4dTVDa
	 VU/ah8BhbHSP7Zn/WLloMyCTvReoPfS42DXTLD7JM1kUySntF5+JaIX8zdVEqK0LbI5+/
	 cpUhisGVx4kQbFl+9GwIAdf9xqLMoB9J7DLLb8m9uh6LwjEHlXGOlmiH11MMyPXksCe6Y
	 Zm3VU/OX7uLgW2o47h1mf72HrgkS76lTADgE5DONt7NfenEaa5lzbpQYgOOl4/5WT3X7Z
	 ebEdkCynA8UCvUOB2WkOdd0pc9G1hkhdWjKhOJ6pK7p/eejbcPYBzWkjBGTYdx0jdKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YCFPfm+k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ghmX/OMt";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B701606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B701606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YCFPfm+k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghmX/OMt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2w6854615
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	og3ajEJDRraIUanQ9jD1B1RqhZUkJkE1X/9yQj8tENk=; b=YCFPfm+kzQ+KeIvq
	qlDk7yJMPs/DJcttLF9x/Qkadkq3HX2em8KnILxiRdbiQwtg6ssqhR3zTLtKi6eM
	TbJQMysM5ps2m9xpN7ojz8+AT69/noKmQZ5TtFQZPM+G3lPi/FlUjD4q83sH68Cb
	Mu5obwXhuuGTg8WkatZPO9aW2PwdFcnGHZinNk+CYkoXDOyJPrVogIieQEGy9C2C
	zs4ZIU6IQ54Fo6nkJduS5LGSvr0LmB+RZlmaAmk9K8p0G1CII377pTSi4w6qHQvg
	e9+Z/Bxwn/aWAiBVPbVctCa7Q5yjDhgY2uO3/L0aDqaZPpdPlt5HNDZzRCTLZnek
	JhNqlQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kybavg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:05:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso1347788685a.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209545; x=1796814345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=og3ajEJDRraIUanQ9jD1B1RqhZUkJkE1X/9yQj8tENk=;
        b=ghmX/OMtwLQHX1o2S0qE3pVI57wRZAvVaOgQts1j+fcZ8Sxlfw23EgQjvmKNFujuAg
         ENtovPM5hPbgvioI5u6HSzpMzDGYCNWim3+/dZaHS7P5jzF6S9kkKQPIHZO/18MSJ2CO
         EmMu/t5daXt+FgmY8zhSHwI68I0Akey/BR0NWri+pCtBuhJVFOOvRRpquNhHwUuWIyAS
         pvdcAGKJDDxv1iL+0AnBAcHnLYC4EaVeOeN3z2bBqiQ1g3rkBwUnZz120to/w30zbCd/
         C7w+u+gF1Oed1Ypa9LZejkmYjYMDA5tq8XTOSZFr5nsHTlj1if02wOKASW6fku12f6YL
         dIlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209545; x=1796814345;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=og3ajEJDRraIUanQ9jD1B1RqhZUkJkE1X/9yQj8tENk=;
        b=M7rooA2++Jia9CkWwPQjvr4XFwSNvKEBfNmC3AbsSSPUH8Y+f8Ii0CHnfyLY8nH2zd
         BLxkKFGYOCzQIxW7a627xLujN3MW3pqBxlf7ZM9URqPuGERtkpX4iQ85qjmp5fkP2Mw6
         V4grEwllCTc/xRzqE4bjIlWUhkTIDBxTJjIOjLT1Zy4pSqb/IyK7Zm2EHy8NahhyU7BA
         5yhfj69cHXHpXwfDNcMlYkLYsdbXvqGnhMgDDhP2Lkhy0+XiOXzCTTuYiWHX+jCZulci
         FaNqeE+u4q7I4mul51s04Rw8W3qEUMoiqsfZXKkSAW6IsyqTl6lMYF0bPRJ4GunGRHpp
         m/UQ==
X-Forwarded-Encrypted: i=1; AL+hErEEvJ1sIZtOw/aiX1GDE9bmjcyKAtZI0KowzGGDLljH6bWllMUdKbLoK4zh+9TLHO3WfeqWJYST5LoU@vger.kernel.org
X-Gm-Message-State: APuU4Z/N7gTssGDzpyFAYtMuuI6+ONhwWjFWX7n7qbk5iZE7NboHG5Z3
	l90qKMV0MjqgDi4Ggv0WzhDH2vdZN6CMOngEBGie/b6L6YcRbKgYHgdVKEq3J0tO56KIirdpjxp
	8Wj+LO1zxl9KOkZDEX9yMzDkIrKM9eMARJoI3RlV/ZYEJclqCAYcLXLIGXPWgZu6u
X-Gm-Gg: AZFdTZe8SKWw8KItVhpCWvbfi89Gok9vOAEdGK71ehAVUOmh7cv+4AEaenVu3nqWO1f
	xI2OYHPSvHeFVqc2tjJ9su2sw2njzXAo5UMQSR4Wos5PzByAjO6gm1vcKFB6pOqO97FltZ1sP3h
	3N45b4Xed+OX5A9YsC4wfBEfmJ+pwPOCLraRIjk0Kv20D0bhvyvshakvvLeO5saXKHn/dcDWM2/
	dodB5Tjyfv3VsFT534qUTs5DGSc6SMai0rrrdBRJgFTqeEE3prgfiM2uc9x2eg9dwkGq/iuQpF3
	Ic90VBYQUOeEJANmSyNh9ZnZ2z01LeZmUCheEh2xnPEU2FIBhsW0oQEbOzV5SL6FhE6PxwvXVKS
	7Z+sIuYJnRH8hIqnIA5TbDTZi/tywj859KQFVOZnElo8BqiuCwKq6lrCEe+ZNTQLpwdDOaGcCtw
	0p4puOvGnCJ0k9ioA08wvMMj2Hr4kOh8Ij41gb
X-Received: by 2002:a05:620a:444d:b0:949:81fb:c7d7 with SMTP id af79cd13be357-949baca1b5amr7444926585a.83.1796209545296;
        Wed, 02 Dec 2026 03:05:45 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:949:81fb:c7d7 with SMTP id af79cd13be357-949baca1b5amr7444920185a.83.1796209544794;
        Wed, 02 Dec 2026 03:05:44 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1825427285a.32.2026.12.02.03.05.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:05:44 -0800 (PST)
Message-ID: <8e69c51f-4c0f-4853-9cde-023d7fe24fc4@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:05:34 +0800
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
Subject: Re: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
 <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0ffb8a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FLyHcNhbEQrPoJo7nF8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX8w/7F0Q+Z/tI
 Xt61SVqn4wWHz/8jYcWEpRLWZIrSC8RnkeXNNywNrMz0zifyps6ly7lMIf7vf0lffcvU8FU4C1m
 cWvByvNTKgUNBe0ryxBwSBtrMK7ZFLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX66su9GzDlwHc
 WP1wOL1/4uAy6WADCbtnsCfTp8OL0R+Lw6399zA8Nt7+bpSeuqvDaGTDuWrFKKH6QrjetxYCJRU
 DGty2leVzH3y+1vDIzg2xyR2/3JiH9K4te5ng4mvoCt+p2Ru33kSblwOtMVItvvcCagSCiqG3PN
 0YioQkurm6V51/FmhB1aTSVYzkSgBQwLT4X7Midkc3gWqKIwO3yuCAxSRhTQab1u/DGbBLE0XTi
 aLH/qAIh1shbKQznL9aQefqSb0o95fYbXOLDbb7onsnnRigwpbDWVzxWN+qSmvGOEf/gX/LeSke
 wT9ZEl+kpXMDklZzSMlWp57n/TSKftAp25s+sHs015/CoPji6WPRADAKFcczh+fOWinWhOK1D0Y
 ubxB4yqMzjyIqbaupgbVX1OG5cggsjdZFERr33HAsj068WGLnS8zrYQ1FG55nnkE+6etgI8ZJxc
 V3X8ciyFNB9Gwo00vMw==
X-Proofpoint-ORIG-GUID: pSi6jdC_4jurHSvEla6zrIm_nJOu-4W8
X-Proofpoint-GUID: pSi6jdC_4jurHSvEla6zrIm_nJOu-4W8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020043

Hi Loic,

On 12/2/2026 6:46 PM, Loic Poulain wrote:
> Hi Wenmeng,
> 
> On Wed, Dec 2, 2026 at 11:00 AM Wenmeng Liu
> <wenmeng.liu@oss.qualcomm.com> wrote:
>>
>> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>>
>> Add support for SM8750 in the camss driver. Add high level resource
>> information along with the bus bandwidth votes. Module level detailed
>> resource information will be enumerated in the following patches of the
>> series.
> 
> Why not fully describe the device here? It looks like this patch
> introduces a non-working device.
> 
This split follows the approach previously used by Hangxiang. I agree 
with your point, and I'll fix it in the next version.

Thanks,
Wenmeng

> 
>>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
>>   drivers/media/platform/qcom/camss/camss.h |  1 +
>>   2 files changed, 24 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
>> index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af447855633e5dd46a39de9c 100644
>> --- a/drivers/media/platform/qcom/camss/camss.c
>> +++ b/drivers/media/platform/qcom/camss/camss.c
>> @@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[] = {
>>          },
>>   };
>>
>> +static const struct resources_icc icc_res_sm8750[] = {
>> +       {
>> +               .name = "ahb",
>> +               .icc_bw_tbl.avg = 150000,
>> +               .icc_bw_tbl.peak = 300000,
>> +       },
>> +       /* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
>> +       {
>> +               .name = "hf_mnoc",
>> +               .icc_bw_tbl.avg = 471860,
>> +               .icc_bw_tbl.peak = 925857,
>> +       },
>> +};
>> +
>>   static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
>>          /* CSIPHY0 */
>>          {
>> @@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resources = {
>>          .vfe_num = ARRAY_SIZE(vfe_res_sm8650),
>>   };
>>
>> +static const struct camss_resources sm8750_resources = {
>> +       .version = CAMSS_8750,
>> +       .pd_name = "top",
>> +       .icc_res = icc_res_sm8750,
>> +       .icc_path_num = ARRAY_SIZE(icc_res_sm8750),
>> +       .csiphy_num = 6,
>> +};
>> +
>>   static const struct camss_resources x1e80100_resources = {
>>          .version = CAMSS_X1E80100,
>>          .pd_name = "top",
>> @@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] = {
>>          { .compatible = "qcom,sm8250-camss", .data = &sm8250_resources },
>>          { .compatible = "qcom,sm8550-camss", .data = &sm8550_resources },
>>          { .compatible = "qcom,sm8650-camss", .data = &sm8650_resources },
>> +       { .compatible = "qcom,sm8750-camss", .data = &sm8750_resources },
>>          { .compatible = "qcom,x1e80100-camss", .data = &x1e80100_resources },
>>          { .compatible = "qcom,x1p42100-camss", .data = &x1p42100_resources },
>>          { .compatible = "qcom,glymur-camss", .data = &x1e80100_resources },
>> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
>> index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aaa16ae154ae99e94 100644
>> --- a/drivers/media/platform/qcom/camss/camss.h
>> +++ b/drivers/media/platform/qcom/camss/camss.h
>> @@ -96,6 +96,7 @@ enum camss_version {
>>          CAMSS_845,
>>          CAMSS_8550,
>>          CAMSS_8650,
>> +       CAMSS_8750,
>>          CAMSS_8775P,
>>          CAMSS_KAANAPALI,
>>          CAMSS_X1E80100,
>>
>> --
>> 2.34.1
>>

