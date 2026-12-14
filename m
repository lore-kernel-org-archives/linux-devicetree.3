Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262750;
	b=2eYlDZ9qurzdgsjqswyAOFOw73jOqX+PCS1DOQld8N0z1GSm3pyvk+3xkQGJtAb+Ae8B
	 ToKOLQRo9IBRVyDVpWbk/kvff64W3ZoKJnaI2gyETUdI3z75EzKhUFiDCeutLHSqNBG+S
	 4xi2DpdtpjMzNSH2lgacosduDH6mJZhhIjaruHC1kjzOY54xQ13WdnXuLgDG3R/RUDvoj
	 kVx8MJ2P7un7MSEX/pXSeZi2sE+KYDfoe3PsDLxfvh2W2E/drXXFXGbmL4R3LQXfNdmwV
	 Ud6tUc1EmQlfMNQjd/aSRF8y4VQIM/5XR1MPxHZfyZoCsuVek0zKIT8oq8ebbNZbIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WNvPsRvV/KfYigkBOeLfc5NJ0W/8rourwQPblPY2iYM=;
	b=Mvs7/BU2PO2Rrfefdf23lPlfZPm5qm09qFJdl3VIoDouNwo9bQPNahKtIR2cRjcOqAML
	 e2ww6n+qybm48oeTpdpueHEdV+E45pQxkGB5ojox3wTFQlh1JmjXZiw6EfzHcE7LltWZL
	 ZT5hGVr23Lu1YCruwvad69QxrJnpZi2gFaSNWq9g3ZpWbF48hLGf0ApK5kRurg0SeJsJR
	 yid4Ngto0ZkuoQQg0SdNT4e1FQJDhqC7lMVu5nBr5Gzy+IHGVitu4olV8iOyVWenzwLQl
	 lFVwEoWOwXlBQVKIXgFDL5N6ngjSMZcKWxv7+2h9mqSojCoFsu/WcjZvVgbxc6G2zDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o06w6xRG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ql96SurM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F62606A6A2
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F62606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o06w6xRG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ql96SurM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx7g962936
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:39:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNvPsRvV/KfYigkBOeLfc5NJ0W/8rourwQPblPY2iYM=; b=o06w6xRG5ESgst1y
	BY0pvHuJIwMPyn9wehVpAKDcluIt8wskeC2fM7V4IsULH73bnFiGGiBilX6vLCfc
	44yIvR1NeLeIQmmtJmqbQoRcVsxn8H27UkEj7jzZAv6v11OSWofTijnqDh9yTre7
	JKgHN6UimxQiNlkXAb0f4icUNCbywZfsTiJXApLu7QoxPh4XzL0LpjiPebLSOfl+
	BJ/Euh3FjF2lStBzqST2xOwe744a0n8y4mSJMGC/AqNtgEgK8uuBHEr2n8ckNywl
	56KK80Ekj+uywJcKPiNUS2yoNyTRxMImpf7or3cqrkMpPHovnsA/V1mfjugT9vZK
	VwRTNw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjxyb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:39:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso36334745ad.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262748; x=1797867548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNvPsRvV/KfYigkBOeLfc5NJ0W/8rourwQPblPY2iYM=;
        b=Ql96SurMcu7jIqWR5wOmv8EFiYXQt1pbY3KHy/9vQ6e4G9oiaXsTHmsU63QH6ik/LG
         tH3ZJlxH/9cncPPswNhW6AIGcmMhkGmJ+4bpdf66uKd5+Hi+pRR5xSv9yxG+aRoOUKO3
         1WZ6soT7ztH/Q++RFwtQxjeOwZguwmjDbfSDWw10iIp9expHB9ibHC5bG35idSgHhdCe
         UPPGhAhg/tfNaX/3CuQ1RT+RGmVOA/8wEUEUFIqQvB5hGxqeTHi/7sDloYPUUbe5u7Q8
         JJF/FDtnnarjthFavAJmqXoPD54HkGP4f3j9CEL5BZTuD0ZR6ntnyEkld4FA27HqbTFF
         S1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262748; x=1797867548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNvPsRvV/KfYigkBOeLfc5NJ0W/8rourwQPblPY2iYM=;
        b=U+QyswBkNXhXVNJAq0Qm9AaTfjV3uqmX5Wt+AiEb4nS59UaUD4BaXpbIEUj32ZyxEj
         n+sowJSPJMIa7TKGtku9YwbUL1pMS/l4uO22DUv8jbbK0w3Alm42c1nceskPxu2Z8sM8
         Bk84jh22JlyfBATPjCewZjuXkcbrqK4LucSg040IrBPMDmJ1vg6M6lWdiwkYwisIHq9G
         X3yXk2P+H4qFHFDw+Npo1MJWTyQC4COJvG7YnIA1/U+Uvwl58D0XMcr00voeSHjHdPpX
         Gb9y906waFEsg57cuvArjzf3UWmeyfWGnHUclWKhhyxzHSRXhsZkD6hUgzW8sA+SJMiR
         nqmg==
X-Forwarded-Encrypted: i=1; AL+hErHTST7XnVdcKLCzW3ui6+ciieqwv51bjgy9FeLFVBVlbpBRj/jt+TMLLabZedTu8mNtAH86FVMGH2JW@vger.kernel.org
X-Gm-Message-State: AB4q+uH43zE90zzOotNUMC14luNeDo9HFpjOp3E2qbGgOef3ziZ1cR21
	ieLailYMLrYtzutZHJmvFGUj4igjoaGAL5I8a22fCEG/Hyjyu7iFTItrHmKD0bsQFxMvy5jRsEo
	epsoJkvcRHgBdjNumMEEK8CsD5EJ33lTFAv9lyL1CzyBS5OA8wo9dWgvMdyapAp/I
X-Gm-Gg: AZFdTZdBzS1J8LKlmHUfSgXBfzz3anJdyjKUaicXG21s6TViQeOQN7CbNmSbAIpojOd
	ARYq1B5unujyNbpAayG4Rj5xyMx45UdHei4aTBi0kssmJ2DpAL1G0vpC6TeuGvOoXoVWd3/L92v
	Um2jYYveJr3lfn9SGuwdNbgPke7olUquSDYT9fOkqyReig3DylLlSUHXtkQO+xIJBkqSbPt3eM9
	QkMFIggNYzke2P7C2OF0eEnf5x1GqN2aWV9sE0XEMJTBW22Gxc800m5wKDRZrixfSlhvSCvPPBU
	OoeCwOXDiCR0d78LtJYxpkrGHSeIMnO5ZoaoG+uX2eGKL1cTNKQWMIiEV08R3M9Lv1LzRczpkBu
	zosDTLdo+Ons47O7b3nBB8hrPE3ib8jzNdJ/65YfqEiBk2F87iXtDKSUoHkf+iA0SwriW5yFp0a
	ByhWXILCxQpkj7wOb0sfLiV77QkZubmojvig1SJg7eqj2z0+A1IQv0rDppmXK3
X-Received: by 2002:a17:90b:5867:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3b8e06499a9mr4440334a91.18.1797262747622;
        Mon, 14 Dec 2026 07:39:07 -0800 (PST)
X-Received: by 2002:a17:90b:5867:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3b8e06499a9mr4440301a91.18.1797262746893;
        Mon, 14 Dec 2026 07:39:06 -0800 (PST)
Received: from [192.168.1.66] (10-35-238-49.southernonline.net. [49.238.35.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5583cesm484342a91.3.2026.12.14.07.39.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:39:06 -0800 (PST)
Message-ID: <928837d9-69ef-4530-b675-307a976401d2@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 21:09:03 +0530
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
Subject: Re: [PATCH v2 1/6] spi: spi-geni-qcom: Add transfer_one_message()
 support
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        devicetree@vger.kernel.org
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-1-cd69894107c8@oss.qualcomm.com>
 <9da35759-23c4-48a9-a07f-8a3ee2657819@oss.qualcomm.com>
Content-Language: en-US
From: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
In-Reply-To: <9da35759-23c4-48a9-a07f-8a3ee2657819@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXxkP4ayjhjXsN
 8E+8FR9fQMX/1iksoym1H6WL300iDm97ZloNZKaccVYQlN8Ps24qKbt5zfzTjqDXppxkgtQQFN3
 wteXQr+YktRwnr++7ZpByInL1FjxzQs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX88FF7IQCjY6M
 8mmcsblOvvI4er/NzXOMW0WHc1DrwPqiPFKMqahR2lMvJn8Vp8Dh4sCy0TssRGAAUdSX/ZiXC+8
 46VIDRajpJmX2hQTPeeS5mxpfZN/7YpCP0KPKy9EqB6MgIkTEdjhsYcs5ryb8gVv20j0gLClN4M
 JqAxBt3/wnss+Jm72JaRLnk/F8CDV3RX1fF4v2sBd0s5S8di889R1wH5t2oSZ0t3s573yTIc1u4
 1UHcinMiuFdMBeJeC5PFtyZ3cgdAS3V51kMfWf17PtIq8jWXuBhZMesuvPO5wHKtBTE1A9AhFoC
 mOGrSSEeREMcoFRIvDLNitNR0RhJzglfNv06EVDP5ANwclsD7i4yltH+JZjETb/RhO5stB0ZHAO
 1PxWHQud06upyDAQFV9w4Yxq8NVeAgYwsGFtj3sAEODmtN7TiMFPEICWvcK1faCX1FToVdQeEqy
 FFM2mNjtNNQ+aZhPG2Q==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200d9c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=7VhZEwCptKl/ZUI7E4EItQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=WmZn1M_Z7lJiD0iRuuIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: X7gH39Vgs-qovPeMgVWVjA6V0FIDLx2s
X-Proofpoint-GUID: X7gH39Vgs-qovPeMgVWVjA6V0FIDLx2s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062



On 12/2/2026 5:02 PM, Praveen Talari wrote:
> Hi Jyothi,
> 
> On 24-11-2026 17:45, Jyothi Kumar Seerapu wrote:
>> The GENI SPI driver currently relies on the SPI core's default
>> transfer_one_message() implementation. Adding Quad SPI (QSPI) support
>> requires driver-managed message sequencing. In particular, GENI QSPI
>> reads require combining a command/address TX phase and an RX data
>> phase into a single hardware command.
>>
>> Add a driver-specific transfer_one_message() implementation, retaining
>> spi_geni_transfer_one() as an internal helper for programming individual
>> transfers. Handle completion, transfer delays, errors and DMA buffer
>> synchronization at the message level.
>>
>> The custom message handler must also provide the GPIO chip-select
>> sequencing and delays previously handled by the SPI core. Track the
>> selected GPIO and its timing and polarity for device switching.
>> Invalidate the cached selection during setup and preserve the software
>> inactive delay for native chip-selects.
>>
>> Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
>> ---
>>   drivers/spi/spi-geni-qcom.c | 245 ++++++++++++++++++++++++++++++++++ 
>> ++++++----
>>   1 file changed, 224 insertions(+), 21 deletions(-)
>>
>> diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
>> index e239c4333055..0a15e75051d8 100644
>> --- a/drivers/spi/spi-geni-qcom.c
>> +++ b/drivers/spi/spi-geni-qcom.c
>> @@ -6,6 +6,7 @@
>>   #define CREATE_TRACE_POINTS
>>   #include <trace/events/qcom_geni_spi.h>
>> +#include <linux/acpi.h>
>>   #include <linux/clk.h>
>>   #include <linux/dmaengine.h>
>>   #include <linux/dma-mapping.h>
>> @@ -15,6 +16,7 @@
>>   #include <linux/io.h>
>>   #include <linux/iopoll.h>
>>   #include <linux/log2.h>
>> +#include <linux/math64.h>
>>   #include <linux/module.h>
>>   #include <linux/panic_notifier.h>
>>   #include <linux/platform_device.h>
>> @@ -109,10 +111,14 @@ struct spi_geni_master {
>>       struct completion abort_done;
>>       struct completion tx_reset_done;
>>       struct completion rx_reset_done;
>> +    struct completion xfer_done;
>>       unsigned int oversampling;
>>       spinlock_t lock;
>>       int irq;
>> -    bool cs_flag;
>> +    struct gpio_desc *cs_gpiod;
>> +    struct spi_delay cs_hold;
>> +    struct spi_delay cs_inactive;
>> +    bool cs_inactive_level;
>>       bool abort_failed;
>>       struct dma_chan *tx;
>>       struct dma_chan *rx;
>> @@ -406,23 +412,23 @@ spi_gsi_callback_result(void *cb, const struct 
>> dmaengine_result *result)
>>       struct spi_controller *spi = cb;
>>       struct spi_geni_master *mas = spi_controller_get_devdata(spi);
>> -    spi->cur_msg->status = -EIO;
>> +    /*
>> +     * Record only failures. msg->status is finalized when the
>> +     * entire SPI message completes.
>> +     */
>>       if (result->result != DMA_TRANS_NOERROR) {
>>           dev_err(&spi->dev, "DMA txn failed: %d\n", result->result);
>>           trace_geni_se_regs(&mas->se);
>> -        spi_finalize_current_transfer(spi);
>> -        return;
>> -    }
>> -
>> -    if (!result->residue) {
>> -        spi->cur_msg->status = 0;
>> +        spi->cur_msg->status = -EIO;
>> +    } else if (!result->residue) {
>>           dev_dbg(&spi->dev, "DMA txn completed\n");
>>       } else {
>>           dev_err(&spi->dev, "DMA xfer has pending: %d\n", result- 
>> >residue);
>>           trace_geni_se_regs(&mas->se);
>> +        spi->cur_msg->status = -EIO;
>>       }
>> -    spi_finalize_current_transfer(spi);
>> +    complete(&mas->xfer_done);
>>   }
>>   static int setup_gsi_xfer(struct spi_transfer *xfer, struct 
>> spi_geni_master *mas,
>> @@ -516,7 +522,7 @@ static int setup_gsi_xfer(struct spi_transfer 
>> *xfer, struct spi_geni_master *mas
>>           dma_async_issue_pending(mas->rx);
>>       dma_async_issue_pending(mas->tx);
>> -    return 1;
>> +    return 0;
>>   }
>>   static u32 get_xfer_len_in_words(struct spi_transfer *xfer,
>> @@ -939,18 +945,209 @@ static int spi_geni_transfer_one(struct 
>> spi_controller *spi,
>>       if (mas->cur_xfer_mode == GENI_SE_FIFO || mas->cur_xfer_mode == 
>> GENI_SE_DMA) {
>>           ret = setup_se_xfer(xfer, mas, slv->mode, spi);
>> -        /* SPI framework expects +ve ret code to wait for transfer 
>> complete */
>> -        if (!ret) {
>> -            if (spi->target)
>> -                gpiod_set_value(mas->ready_gpio, 1);
>> -            ret = 1;
>> -        }
>> +        if (!ret && spi->target)
>> +            gpiod_set_value(mas->ready_gpio, 1);
>>           return ret;
>>       }
>> +
>>       return setup_gsi_xfer(xfer, mas, slv, spi);
>>   }
>> +static int spi_geni_setup(struct spi_device *slv)
>> +{
>> +    struct spi_geni_master *mas = spi_controller_get_devdata(slv- 
>> >controller);
>> +
>> +    /* The core deasserts CS after setup, possibly with a new 
>> polarity. */
>> +    if (!(slv->mode & SPI_NO_CS) && mas->cs_gpiod == 
>> spi_get_csgpiod(slv, 0))
>> +        mas->cs_gpiod = NULL;
>> +
>> +    return 0;
>> +}
>> +
>> +static void spi_geni_set_cs(struct spi_device *spi_slv, bool enable)
> Why can’t we export the SPI core API and use it directly, since the 
> current implementation is almost duplicate code?

Hi Praveen,
Currently, spi_set_cs() is private to the SPI core. Would exposing this 
helper, or introducing a suitable controller-facing helper, be 
acceptable as a prerequisite patch?

Also, The driver-specific message handler is needed to combine the QSPI 
command and receive phases into one hardware command. Replacing the 
default handler therefore also requires handling GPIO CS sequencing 
previously performed by the core.

So, i feel better to follow like other existing controller drivers way 
to use these in controller driver.
>> +{
>> +    struct gpio_desc *cs_gpiod = spi_get_csgpiod(spi_slv, 0);
>> +    struct spi_geni_master *mas = spi_controller_get_devdata(spi_slv- 
>> >controller);
>> +    bool level = true;
>> +
>> +    if (spi_slv->mode & SPI_NO_CS)
>> +        cs_gpiod = NULL;
>> +
>> +    /* Release a previously selected GPIO before switching devices. */
>> +    if (mas->cs_gpiod && (!enable || mas->cs_gpiod != cs_gpiod)) {
>> +        spi_delay_exec(&mas->cs_hold, NULL);
>> +        gpiod_set_value_cansleep(mas->cs_gpiod, mas->cs_inactive_level);
>> +        spi_delay_exec(&mas->cs_inactive, NULL);
>> +        mas->cs_gpiod = NULL;
>> +    }
>> +
>> +    /* Preserve the software inactive delay for hardware-controlled 
>> CS. */
>> +    if (!cs_gpiod && !enable && !(spi_slv->mode & SPI_NO_CS))
>> +        spi_delay_exec(&spi_slv->cs_inactive, NULL);
>> +
>> +    if (!enable || !cs_gpiod || mas->cs_gpiod == cs_gpiod)
>> +        return;
>> +
>> +    /* DT polarity is handled by gpiolib; ACPI uses SPI_CS_HIGH. */
>> +    if (is_acpi_device_node(dev_fwnode(&spi_slv->dev)) &&
>> +        !(spi_slv->mode & SPI_CS_HIGH))
>> +        level = false;
>> +
>> +    gpiod_set_value_cansleep(cs_gpiod, level);
>> +    spi_delay_exec(&spi_slv->cs_setup, NULL);
>> +
>> +    /* GPIOs belong to the controller; do not retain a spi_device 
>> pointer. */
>> +    mas->cs_gpiod = cs_gpiod;
>> +    mas->cs_hold = spi_slv->cs_hold;
>> +    mas->cs_inactive = spi_slv->cs_inactive;
>> +    mas->cs_inactive_level = !level;
>> +}
>> +
>> +static void spi_geni_dma_sync(struct spi_controller *spi,
>> +                  struct spi_transfer *xfer, bool for_device)
>> +{
>> +    /* The core maps buffers with DMA_ATTR_SKIP_CPU_SYNC. */
>> +    if (for_device) {
>> +        if (xfer->tx_sg_mapped)
>> +            dma_sync_sgtable_for_device(spi->cur_tx_dma_dev,
>> +                            &xfer->tx_sg, DMA_TO_DEVICE);
>> +        if (xfer->rx_sg_mapped)
>> +            dma_sync_sgtable_for_device(spi->cur_rx_dma_dev,
>> +                            &xfer->rx_sg, DMA_FROM_DEVICE);
>> +    } else {
>> +        if (xfer->rx_sg_mapped)
>> +            dma_sync_sgtable_for_cpu(spi->cur_rx_dma_dev,
>> +                         &xfer->rx_sg, DMA_FROM_DEVICE);
>> +        if (xfer->tx_sg_mapped)
>> +            dma_sync_sgtable_for_cpu(spi->cur_tx_dma_dev,
>> +                         &xfer->tx_sg, DMA_TO_DEVICE);
>> +    }
>> +}
>> +
>> +static int spi_geni_wait_for_xfer(struct spi_controller *spi,
>> +                  const struct spi_transfer *xfer)
> 
> Same comment as above.
The core wait helper uses a different completion object and calculates 
timing for one SPI transfer.
> 
> 
> Thanks,
> 
> Praveen Talari
> 
>> +{
>> +    struct spi_geni_master *mas = spi_controller_get_devdata(spi);
>> +    u64 bits, ms;
>> +
>> +    if (spi_controller_is_target(spi)) {
>> +        /* A target cannot predict when its peer will supply clocks. */
>> +        if (wait_for_completion_interruptible(&mas->xfer_done)) {
>> +            dev_dbg(mas->dev, "SPI transfer interrupted\n");
>> +            return -EINTR;
>> +        }
>> +        return 0;
>> +    }
>> +
>> +    bits = (u64)xfer->len * BITS_PER_BYTE;
>> +    ms = div_u64(bits * MSEC_PER_SEC, xfer->speed_hz ?: 100000);
>> +    ms = min_t(u64, ms * 2 + 200, UINT_MAX);
>> +
>> +    if (!wait_for_completion_timeout(&mas->xfer_done, 
>> msecs_to_jiffies(ms))) {
>> +        dev_err(mas->dev, "Transfer timed out\n");
>> +        return -ETIMEDOUT;
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>> +static int spi_geni_transfer_one_message(struct spi_controller *spi,
>> +                     struct spi_message *msg)
>> +{
>> +    struct spi_geni_master *mas = spi_controller_get_devdata(spi);
>> +    struct spi_device *spi_slv = msg->spi;
>> +    struct spi_transfer *xfer, *next_xfer;
>> +    bool keep_cs = false;
>> +    bool dma_synced = false;
>> +    bool started = false;
>> +    int ret = 0;
>> +
>> +    xfer = list_first_entry(&msg->transfers, struct spi_transfer, 
>> transfer_list);
>> +    spi_geni_set_cs(spi_slv, !xfer->cs_off);
>> +
>> +    list_for_each_entry(xfer, &msg->transfers, transfer_list) {
>> +        if ((xfer->tx_buf || xfer->rx_buf) && xfer->len) {
>> +            reinit_completion(&mas->xfer_done);
>> +
>> +            /* Synchronize buffers only for DMA; the SE FIFO path 
>> uses CPU access. */
>> +            dma_synced = mas->cur_xfer_mode == GENI_GPI_DMA ||
>> +                     ((xfer->tx_sg.nents || xfer->rx_sg.nents) &&
>> +                      xfer->tx_sg.nents <= 1 && xfer->rx_sg.nents <= 1);
>> +            if (dma_synced)
>> +                spi_geni_dma_sync(spi, xfer, true);
>> +
>> +            ret = spi_geni_transfer_one(spi, spi_slv, xfer);
>> +            if (ret < 0) {
>> +                dev_err(mas->dev, "Transfer failed: %d\n", ret);
>> +                goto out_err;
>> +            }
>> +            started = true;
>> +
>> +            ret = spi_geni_wait_for_xfer(spi, xfer);
>> +            if (ret)
>> +                goto out_err;
>> +
>> +            /* DMA errors and target aborts are reported through msg- 
>> >status. */
>> +            if (msg->status != -EINPROGRESS) {
>> +                ret = msg->status;
>> +                goto out_err;
>> +            }
>> +            if (dma_synced) {
>> +                spi_geni_dma_sync(spi, xfer, false);
>> +                dma_synced = false;
>> +            }
>> +        } else if (xfer->len) {
>> +            dev_err(&spi_slv->dev,
>> +                "Bufferless transfer has length %u\n", xfer->len);
>> +            ret = -EINVAL;
>> +            goto out_err;
>> +        }
>> +
>> +        msg->actual_length += xfer->len;
>> +        ret = spi_transfer_delay_exec(xfer);
>> +        if (ret)
>> +            goto out_err;
>> +
>> +        next_xfer = list_is_last(&xfer->transfer_list, &msg- 
>> >transfers) ?
>> +                NULL : list_next_entry(xfer, transfer_list);
>> +        if (!next_xfer) {
>> +            keep_cs = xfer->cs_change;
>> +        } else if (xfer->cs_change) {
>> +            if (!xfer->cs_off)
>> +                spi_geni_set_cs(spi_slv, false);
>> +
>> +            spi_transfer_cs_change_delay_exec(msg, xfer);
>> +
>> +            if (!next_xfer->cs_off)
>> +                spi_geni_set_cs(spi_slv, true);
>> +        } else if (xfer->cs_off != next_xfer->cs_off) {
>> +            spi_geni_set_cs(spi_slv, xfer->cs_off);
>> +        }
>> +    }
>> +
>> +out_err:
>> +    if (!ret && msg->status != -EINPROGRESS)
>> +        ret = msg->status;
>> +
>> +    if (ret && started)
>> +        spi_geni_handle_err(spi, msg);
>> +
>> +    /* Return buffer ownership only after DMA has completed or been 
>> stopped. */
>> +    if (dma_synced)
>> +        spi_geni_dma_sync(spi, xfer, false);
>> +
>> +    if (ret || !keep_cs)
>> +        spi_geni_set_cs(spi_slv, false);
>> +
>> +    if (msg->status == -EINPROGRESS)
>> +        msg->status = ret;
>> +
>> +    spi_finalize_current_message(spi);
>> +
>> +    return ret;
>> +}
>> +
>>   static irqreturn_t geni_spi_isr(int irq, void *data)
>>   {
>>       struct spi_controller *spi = data;
>> @@ -985,8 +1182,6 @@ static irqreturn_t geni_spi_isr(int irq, void *data)
>>           if (m_irq & M_CMD_DONE_EN) {
>>               if (mas->cur_xfer) {
>> -                spi_finalize_current_transfer(spi);
>> -                mas->cur_xfer = NULL;
>>                   /*
>>                    * If this happens, then a CMD_DONE came before all the
>>                    * Tx buffer bytes were sent out. This is unusual, log
>> @@ -1011,6 +1206,9 @@ static irqreturn_t geni_spi_isr(int irq, void 
>> *data)
>>                           mas->rx_rem_bytes, mas->cur_bits_per_word);
>>                       trace_geni_se_regs(se);
>>                   }
>> +
>> +                complete(&mas->xfer_done);
>> +                mas->cur_xfer = NULL;
>>               } else {
>>                   complete(&mas->cs_done);
>>               }
>> @@ -1033,7 +1231,7 @@ static irqreturn_t geni_spi_isr(int irq, void 
>> *data)
>>           if (!mas->tx_rem_bytes && !mas->rx_rem_bytes && xfer) {
>>               if (spi->target)
>>                   gpiod_set_value(mas->ready_gpio, 0);
>> -            spi_finalize_current_transfer(spi);
>> +            complete(&mas->xfer_done);
>>               mas->cur_xfer = NULL;
>>           }
>>       }
>> @@ -1065,11 +1263,14 @@ static irqreturn_t geni_spi_isr(int irq, void 
>> *data)
>>   static int spi_geni_target_abort(struct spi_controller *spi)
>>   {
>> +    struct spi_geni_master *mas = spi_controller_get_devdata(spi);
>> +
>>       if (!spi->cur_msg)
>>           return 0;
>> +    spi->cur_msg->status = -ECANCELED;
>>       handle_se_timeout(spi);
>> -    spi_finalize_current_transfer(spi);
>> +    complete(&mas->xfer_done);
>>       return 0;
>>   }
>> @@ -1187,8 +1388,9 @@ static int spi_geni_probe(struct platform_device 
>> *pdev)
>>       spi->num_chipselect = 4;
>>       spi->max_speed_hz = 50000000;
>>       spi->max_dma_len = 0xffff0; /* 24 bits for tx/rx dma length */
>> +    spi->setup = spi_geni_setup;
>>       spi->prepare_message = spi_geni_prepare_message;
>> -    spi->transfer_one = spi_geni_transfer_one;
>> +    spi->transfer_one_message = spi_geni_transfer_one_message;
>>       spi->can_dma = geni_can_dma;
>>       spi->dma_map_dev = dev->parent;
>>       spi->auto_runtime_pm = true;
>> @@ -1200,6 +1402,7 @@ static int spi_geni_probe(struct platform_device 
>> *pdev)
>>       init_completion(&mas->abort_done);
>>       init_completion(&mas->tx_reset_done);
>>       init_completion(&mas->rx_reset_done);
>> +    init_completion(&mas->xfer_done);
>>       spin_lock_init(&mas->lock);
>>       if (spi->target) {
>>
> 

