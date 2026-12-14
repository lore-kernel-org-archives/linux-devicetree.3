Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262917;
	b=y08B1T6KRG3Eh2SGY9JOjfoA0lk0fZzfAyRVANC6DO1GyGLf1mjthJjPetVuwxBMH2qC
	 BXuCGbJ2JLyK+JukvtJ9VPecTLoGtnfkNaNLlzxIwx35bY4Cqnt4RkuonQRyvuitfF1I0
	 Iz6YLMNb9wzKNBkDwFNTgWcorMiK1eFVaeEkg7h1KDklU1Co0Tx0MipeZpK0C1PiWNh7u
	 OOSmMAblRrP0ieFnR5G9YwqFAFuafD7zsyzhbUTU8H2DYve2ncpIwX5GoYsSqMJiCh2Pm
	 bIgrRP4QIyMsSPy/py4Wn2X46JllFPp2+c5pWvzMHvDgyPffO6I9nsMFE9ROO/1Y0hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=;
	b=Q9YzPWGzfe/NYE/H5BKtHAlauDZsFDP+0iIIP6xW1DkA1HEG4IjcPgXlBEfm2734cnZR
	 p4kttc6x2Vj9GZnXuZAbE4hQboBz6MI4ZKRqb+P0JLnf4F10iME7Kf+bH1KEoeBWh9wSg
	 QLSvLLE9nsNNWyIpKy9K0hn5Ypk2OFHDDeDH9s04PXyR8wMzz9hRzatIRhYsw48wNdnSi
	 xmElgxX7Bg0kOyiiZzE9TFXDmwB0kuiBK7mujx/aIJ63E+t9VBN9vFH+LmiaoT0A+IiXT
	 xrsAMTcZTSqZnZo+ykb1NKyBJ1C/YvvrKZIuY70vTc1CjrgM8EQotUMcRVrYfKK09Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OlvcBGt/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgUld3iV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E6B606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E6B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OlvcBGt/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgUld3iV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx8R962936
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:41:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=; b=OlvcBGt/T5EIdLJ3
	eULXWMRdODjCn/5cVwORZ78LR4fHkWM7BJYlQHho8VMv9KK6Xoz0ej5Ow4GezvZ6
	5vnoKOCI+LApkPynSypBzoW2d4R+1lRmTonQrcnVK3LKAvngMVSl/79F0Z4MG3Ep
	mkrioYyxPEpb993aQkROaWfh4HpBiK0GAkhocx5few1rLTVMZZfTZiXjln8mGned
	4c4iMJ/sFdGuF3Zv/TVkwOva9/vHLXT9HZ/VGyJZhuXNuXpBzAVRfcwP/d00IPOJ
	ocBE8iKcYRM1LAIhRSFL7+7+k0U1uh0QWz2sC73SM3LW6sozYW3QrR4VyTUskfZP
	GB09jQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjyed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:41:55 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso3094549a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262915; x=1797867715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=;
        b=kgUld3iVnyVDJFqMdOBT1dOdf49bA50mV9PtNxJgTvXdTcZZ35Pnru02XmBl2ryRmO
         pAqLCuspvYnbEzAvCXMkYWpJXRGG+QtxdbrnjB+al4xVVnJTZYnDU1NDYAwsyfy5zzPp
         v1AD+rx0mXBsxEH67RBu5/g+SHMGKuTzNtb/BMspS5uPeNUxSYwy3V6lsYpELOZKrfNR
         nwhhqd8UluYj1oJXaLS0QnkuiYVNsygqaKCUtre2wQ0jTBHBXOGpqK31WF7GQomlfTZO
         i/1Vk0myQPFJHRRxWkTwaSUZ5bkpL2+wULqcwrmlma/rDe5H4OGMPn1qQP7TZiQy5ZZc
         K1Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262915; x=1797867715;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pzfi3Dm0JZJTiZub2P1FzYZbhLt45qG6DtoXQZ7Y8Zk=;
        b=W5qHK8Fm+o503r6PgstwtUyaYIXqTP4144DgzY4omR1OQPUq54ofQJIEGX+AH5fqDY
         rsvfV+wQSGxQ74KHbcOzB+v7NXiI8H27xq9BFE6Q73FnnCXmHAciS7BPW8tRPa1IGgtF
         FzX0KmxTgLZLNWKyAEdkJ5g9ARGM2Bfl2ll3soEXNdmHCNzNasxf9e4U+0AWw6ysLAmb
         R/x75x7qVLXNJMuxDDfaiQ9b2XXK3EnXVFbFQyhLGWcuJqLIfrSZyLaIMr6KVBNHNJoe
         B69Rjyr0Ejqrs0AOTRxuuLGLwO99mKjHov+7dh19DBGaurBf2YiHNAwnzi/mC5PNzgu4
         3Q8A==
X-Forwarded-Encrypted: i=1; AL+hErFSCkQsVPcv3NnQ6Sz0lW8bj+kYp4SvETN0vPUGtz7j92ghSXVdr9Zfg8qzjsnvufBeR8dW7CBBP3F/@vger.kernel.org
X-Gm-Message-State: AB4q+uHbxF34pet0buSL4tsgKpEM4zmz8+j7Iv+PQpenm3TuQ7JtfV7i
	tHVdGdkTgk40oOvHsWqxw66FPa17f8qjKnmCbWgr7svwEyKlX2i9TymV5M4F7gZgUAXTq/awTu3
	0IwmJ+fI6cNtRo3EdLE1hb4W8OTK2VxFVQfcdUDKocYuOckIm8Hf5ZqDUWtOgX1xlbaBCU1Ah
X-Gm-Gg: AZFdTZdStgS/piXhUYCLKNZzmimtBHswX+6kc1sCbQ8p7e8CCRpwI022YrewU7xNuPp
	AziaplfGmzRn7TmQGE9HZU2AWjQu3Iaj7rhk3m7jUrKDhuQBHX1CpIjMLJZism1MmRCdnQYevwk
	KR76oOC2cYsmvBfw5Dd/+XmU/nq02FxMfHJKZFZ8zUEtY8AGAiGS06b3rOjaOPRMWdEyxlOpfLp
	YitF8gitkMG8ZmAZv41cV78pFhtqOIHIGxI+ZbmTzJ6kAHWVoO0BTSwgE+2vS03dqeIxYXt1SHq
	as8l1yJaPffvSu/jMGPtLcgrB0254tkXr3kNqGyQWep7D/J76Wpm9ohIRy3Zzj3Z3ra4S/r//yj
	rP3Zv+ZaGPKulXolnfKwVqTLLgSDBzBnVvx4XVD9RutMYEQZih1Z6Pjdbt4KH0RjZSQJ/LeSb5i
	NVLxSG5QkaZz47xOpHX8WrgEnPgmAz4FZyJcPmbQV2BdAzw6ucN7eMRBGPGX5b
X-Received: by 2002:a17:90b:5106:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b8ea010409mr4905154a91.55.1797262914385;
        Mon, 14 Dec 2026 07:41:54 -0800 (PST)
X-Received: by 2002:a17:90b:5106:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b8ea010409mr4905124a91.55.1797262913797;
        Mon, 14 Dec 2026 07:41:53 -0800 (PST)
Received: from [192.168.1.66] (10-35-238-49.southernonline.net. [49.238.35.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b29b9sm3971736b3a.16.2026.12.14.07.41.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:41:53 -0800 (PST)
Message-ID: <9e426d3a-1601-4215-a922-99f33ec5e03e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 21:11:47 +0530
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
Subject: Re: [PATCH v2 5/6] dmaengine: qcom: gpi: Add QSPI protocol support
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-5-cd69894107c8@oss.qualcomm.com>
 <axHjkp-QKQvKCfX8@SMW015318>
 <b67314c8-42f0-42d2-94e3-980149d82dbb@oss.qualcomm.com>
 <ayAI4tXPP59fyYqi@SMW015318>
Content-Language: en-US
From: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
In-Reply-To: <ayAI4tXPP59fyYqi@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXzARk1OEPqWEd
 GJhmC0t2QWvEA1B7JKeGe+rUQ9fUg4b/JyGgQMoFr+OOuW0zFDgCJA05rzv/PR3U6pDM+6XYbW/
 KvvdGLI9TU3hf9v2OOt1DxJkFcNxr38=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX+yHL7fajvb8I
 9n0nr7uu1O4WSI3Os8GMh6lE5ZOV///gzO+4XqSB8xjVdTHTufwvv9BSlp7wHozNlK38uI/311U
 7Spsxh3VjSOAXkjnPQVbzdstby1Ll1OEaumhK6rTsVBm988hGoh1Y7UFwnpI5LxJBEH/kJqhMwX
 STzi5kzAE+PK56RGUnCKZHemqwp5EipAAPmQ5KZK2qtLU+ji1yCCZ3cqHedkXHcwmM4Q3Y60FX3
 hEv3YQhkJFV/4rqINrxNfdnYpakrnoWHlXJeIRSX++RR7DcKIolRxfbYcMPz8r/zDmlBs331tk5
 jgFyahLsPYWLBb6gy1i09rgvNlTnjKibaG/JkIKI+ntsvdMjMM1ZvZTl8NnmMLVyeCz91i4gkrF
 fo/OB2dukhpY0OHPoJeROF6fHpcOVpN+OdJKI3vVVMTRirseDziJcYZzqFqh41wcFDChRCVuOBw
 TbCzSzeLk2WKmcgTmJA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200e43 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=7VhZEwCptKl/ZUI7E4EItQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qvJQ2JkzGgkyazI-Md4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: bzI6JPk8s8MmT_518Gwtk0-PUFMLlPGv
X-Proofpoint-GUID: bzI6JPk8s8MmT_518Gwtk0-PUFMLlPGv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062



On 12/14/2026 8:48 PM, Frank Li wrote:
> On Mon, Dec 14, 2026 at 08:39:34PM +0530, Jyothi Kumar Seerapu wrote:
>>
>>
>> On 12/4/2026 3:18 AM, Frank Li wrote:
>>> On Tue, Nov 24, 2026 at 05:45:26PM +0530, Jyothi Kumar Seerapu wrote:
>>>> QSPI reuses the SPI TRE format but requires protocol-specific handling
>>>> for GO TRE fragmentation, transfer mode selection and dummy cycles.
>>>>
>>>> Translate the QCOM_GPI_QSPI DT client identifier to hardware protocol
>>>> encoding 9 when programming the channel's SCRATCH_0 register. Retain
>>>> the DT identifier for protocol-specific driver operations and leave
>>>> the existing SPI, UART and I2C hardware mappings unchanged.
>>>>
>>>> Add QSPI support to the SPI TRE generation path and extend
>>>> gpi_spi_config with transfer mode and dummy-cycle parameters. Encode
>>>> dummy cycles in CONFIG0 and select the QSPI GO format for single,
>>>> dual and quad SDR transfers, preserving the existing SPI encoding.
>>>>
>>>> Add SPI_TX_RX to the shared DMA interface for sequential TX-then-RX
>>>> transactions. Enable RX end-of-transfer events for QSPI TX-then-RX
>>>> commands so clients can wait for both DMA completions.
>>>>
>>>> Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
>>>> ---
>>>>    drivers/dma/qcom/gpi.c           | 32 ++++++++++++++++++++++++++------
>>>>    drivers/spi/spi-geni-qcom.c      |  1 -
>>>>    include/linux/dma/qcom-gpi-dma.h |  6 ++++++
>>>>    3 files changed, 32 insertions(+), 7 deletions(-)
>>>>
>>>> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
>>>> index f2a2f653cc0b..59d9a393120e 100644
>>>> --- a/drivers/dma/qcom/gpi.c
>>>> +++ b/drivers/dma/qcom/gpi.c
>>>> @@ -36,6 +36,7 @@
>>>>    #define TRE_SPI_C0_CS		BIT(11)
>>>>    #define TRE_SPI_C0_CPHA		BIT(12)
>>>>    #define TRE_SPI_C0_CPOL		BIT(13)
>>>> +#define TRE_SPI_C0_DUMMY_CYCLES	GENMASK(21, 14)
>>>>    #define TRE_SPI_C0_TX_PACK	BIT(24)
>>>>    #define TRE_SPI_C0_RX_PACK	BIT(25)
>>>>
>>>> @@ -48,6 +49,10 @@
>>>>    #define TRE_SPI_GO_CS		GENMASK(10, 8)
>>>>    #define TRE_SPI_GO_FRAG		BIT(26)
>>>>
>>>> +/* QSPI GO WD0 */
>>>> +#define TRE_QSPI_GO_FRAG	BIT(22)
>>>> +#define TRE_QSPI_GO_MODE	GENMASK(31, 28)
>>>> +
>>>>    /* GO WD2 */
>>>>    #define TRE_RX_LEN		GENMASK(23, 0)
>>>>
>>>> @@ -206,6 +211,7 @@ enum CNTXT_OFFS {
>>>>    #define GPII_n_CH_k_QOS_OFFS(n, k)		(0x2005C + (0x4000 * (n)) + (0x80 * (k)))
>>>>
>>>>    /* Scratch registers */
>>>> +#define GPI_QSPI_PROTOCOL_ID		9
>>>>    #define GPII_n_CH_k_SCRATCH_0_OFFS(n, k)	(0x20060 + (0x4000 * (n)) + (0x80 * (k)))
>>>>    #define GPII_n_CH_k_SCRATCH_0_SEID		GENMASK(2, 0)
>>>>    #define GPII_n_CH_k_SCRATCH_0_PROTO		GENMASK(7, 4)
>>>> @@ -482,7 +488,7 @@ struct gchan {
>>>>    	struct virt_dma_chan vc;
>>>>    	u32 chid;
>>>>    	u32 seid;
>>>> -	u32 protocol;
>>>> +	u32 protocol; /* DT client protocol identifier */
>>>>    	struct gpii *gpii;
>>>>    	enum gpi_ch_state ch_state;
>>>>    	enum gpi_pm_state pm_state;
>>>> @@ -1264,6 +1270,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>    	u32 id = gpii->gpii_id;
>>>>    	u32 chid = chan->chid;
>>>>    	u32 pair_chid = !chid;
>>>> +	u32 protocol = chan->protocol;
>>>>
>>>>    	if (send_alloc_cmd) {
>>>>    		ret = gpi_send_cmd(gpii, chan, GPI_CH_CMD_ALLOCATE);
>>>> @@ -1274,6 +1281,10 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>    		}
>>>>    	}
>>>>
>>>> +	/* Translate the DT client identifier to the hardware protocol encoding. */
>>>> +	if (protocol == QCOM_GPI_QSPI)
>>>> +		protocol = GPI_QSPI_PROTOCOL_ID;
>>>> +
>>>>    	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_0_CONFIG,
>>>>    		      GPII_n_CH_k_CNTXT_0(ring->el_size, 0, chan->dir, GPI_CHTYPE_PROTO_GPI));
>>>>    	gpi_write_reg(gpii, chan->ch_cntxt_base_reg + CNTXT_1_R_LENGTH, ring->len);
>>>> @@ -1283,7 +1294,7 @@ static int gpi_alloc_chan(struct gchan *chan, bool send_alloc_cmd)
>>>>    	gpi_write_reg(gpii, chan->ch_cntxt_db_reg + CNTXT_5_RING_RP_MSB - CNTXT_4_RING_RP_LSB,
>>>>    		      upper_32_bits(ring->phys_addr));
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_0_OFFS(id, chid),
>>>> -		      GPII_n_CH_k_SCRATCH_0(pair_chid, chan->protocol, chan->seid));
>>>> +		      GPII_n_CH_k_SCRATCH_0(pair_chid, protocol, chan->seid));
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_1_OFFS(id, chid), 0);
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_2_OFFS(id, chid), 0);
>>>>    	gpi_write_reg(gpii, gpii->regs + GPII_n_CH_k_SCRATCH_3_OFFS(id, chid), 0);
>>>> @@ -1728,6 +1739,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
>>>>    		tre->dword[0] |= u32_encode_bits(spi->loopback_en, TRE_SPI_C0_LOOPBACK);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->clock_pol_high, TRE_SPI_C0_CPOL);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->data_pol_high, TRE_SPI_C0_CPHA);
>>>> +		tre->dword[0] |= u32_encode_bits(spi->dummy_cycles, TRE_SPI_C0_DUMMY_CYCLES);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_TX_PACK);
>>>>    		tre->dword[0] |= u32_encode_bits(spi->pack_en, TRE_SPI_C0_RX_PACK);
>>>
>>> I can't understand why need put these control dwords in dma engine drivers.
>>> Suppose it should be prepare at slave side, then pass these information
>>> at prep_sg or other dma APIs.
>>>
>>> A similar case at drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
>>>
>>> These implement is also many years ago.
>>>
>>> May use struct dma_slave_config's void *peripheral_config;
>>>
>>> Then use new API dmaengine_prep_config_sg(), which combine config and prep.
>>>
>>> Frank
>> Hi Frank,
>>
>> The GENI SPI driver already supplies the peripheral settings through
>> dma_slave_config.peripheral_config. This patch adds the QSPI dummy-cycle
>> setting to that existing interface.
>> GPI hardware consumes these settings through CONFIG0 TREs, so their
>> hardware-specific encoding remains in the GPI driver.
>> Converting to dmaengine_prep_config_sg() would also affect the existing SPI
>> path, rather than only QSPI.
> 
> It becomes more hard to switch after add more options. Convert is not
> difficult as what you image. Try it.
> 
> Frank
Hi Frank,
Understood. Are you expecting the conversion to 
dmaengine_prep_config_sg() as a prerequisite patch within this QSPI 
series, or would a separate series be acceptable?

