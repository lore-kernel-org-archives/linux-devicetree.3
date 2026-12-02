Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211141;
	b=fChpuTYSx2CBnJodpOuEPnR6kZdOSpJ5ENRB03Wi1+SuK8uFFdHhGGtU3O+L/dVzmoBt
	 UuM/D8UIjrATok+7+Z2pJqbzYDpkEKXZVGg8EsUXhY+9QromLHlZs2qu366B+v91jAhB7
	 908PMrCP6mpaYTnkgXcUtrlUHbx9FuZTnltYyVpfb2YpizcjhwoiHAy2N0p9QxN4ztAYs
	 3oMxMt8+KaFOfp9jObQW7YxZXgmarqjC+KXu6f3wQgF490bPVSNC/S/0XZr/6ieF7Fl67
	 K71/z1VhOdQRG7xs/9gh1WKKCqicsY20rpxeFvfKLO603Q46L9uhI0fNWQODBX/mPkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v8xsivRxeABmWlquQrdBrkubaO0Q2be0OKQnfzlepio=;
	b=uG1IRUlkD7e5xTRaHDggnbqWgXDTdPGq2WcizYD+MOZo9iYnKjx5VVIbGV+eVPypyTZw
	 WLdi1OE2lkuR+Nj7mGnHw+xFFgz9ieZj+cssXFwxYT35T7qGXUESvkbOQiXw27DWf3dZD
	 qdfqFZMzoKVxvHr1nQeLSRDcLrUGawv1q4rjg5WxoeyRMu5jZvCUo0Evvqp9XHxx67o7s
	 A//34E9tp3gnGKouyPLWn18kXpkUavRUEGwYlVx0rYI0sGUkfJ4bAU02DikZpwxCFXCVa
	 wrJXPQq69HRQpZVuY76/DkVbsw6JIaR/shugklVQLw/8Ji6kiLqJ5RBHnRR3rJWc32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGYLhgWl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTqJ90l8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC3D606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGYLhgWl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTqJ90l8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMbU672570
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:32:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v8xsivRxeABmWlquQrdBrkubaO0Q2be0OKQnfzlepio=; b=KGYLhgWlTGq5AO4U
	VY08vKruFFqs2Qwb+/CFMNZb1036RSI6S8ELLz2JOhOJbJxWwEbP8u37/tokQ/iv
	QuJLwx9EvMIiE2W5RW/6rvkqGDDg7edjNnbWa8k/svQIcaOOFJ3RJZJTk+YBHS0u
	2JRYFM4IGzsiu/qL23vkR5zIqobUJRpSOcy13WtAnLH+K/2lVYOEoXx0uZ0nkndP
	KMjr6W3YKT58l/i1NjPUMBweTamMJnIL1EJcR6q7BBMXMQy5+9ZUsNuFo7Sk01pT
	2ave/N/qzEr+VT1JVAXXd0NYnwLnuYPQDeqKjc+JBcYC6YEi/A8AnVxrjeaCXusO
	JP2pdw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3b8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:32:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so14618282eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211139; x=1796815939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8xsivRxeABmWlquQrdBrkubaO0Q2be0OKQnfzlepio=;
        b=cTqJ90l8I42bUqpZC45xDY6QoOm6MFa/rB9z24va4DJ9NOJNB410g+Tcqp4FPmBhRV
         6QLURe8fCsjc51CaUQlyhtodfCTiC546NvzjSZS3o6HiXne7Cr+Ox56oYjh6GCCDBpi5
         VM1Tw/5wTUM0qur8+qYZkr/QbiX06A2oarq4eo7U8E4Zwx+ktfJnJGWpWrl1FyRQfhKY
         r72u42Sdsgpo/z9NmLTyigoQEjxRtdUUFt0sbvzDRldCJvh3rovEpyXLEb4T+5lUwxdu
         tqlpYnDSDj5KUoOQ6GrK81vru2CPdlbFr9dWCR0eNiRffV7m9d7WqHBrtLYQLblhvH2D
         0AIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211139; x=1796815939;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8xsivRxeABmWlquQrdBrkubaO0Q2be0OKQnfzlepio=;
        b=p1lYuzjvA+1dnSgOhMeEk7GyD7mwo6G86ip3GKpPcltQ5MCQByLZVha9hhGGNUogPI
         bCTRrfCEj/ullFxwIurnG4TxQPR4GC1OlIm3V77UbGqUJuHFDaS4HRq9rxkAIApnHdX/
         1D/t4pG31gwCLoh443rxVgnUG/Jnw8cpXaQl17G3ZK8KQZDhBJycmCAdcgueP54G3q2C
         Exi8RfvCJhG6t4KZsRuecQNOUbqMC4ofNVZuNl4OApanEO2iOjos5lglOauPVzbbJNoo
         6e5PoNM888p05LapeHT9IAdD4PwkirkSnjDEoQmzE6zOLVfCPR7SSQfuwBBp5IQiu1LN
         SgOQ==
X-Gm-Message-State: APuU4Z98BDk2oVTbH/sPd6x5FBW2/lNFr/8ClsWF8TuxHNwk0njQVxXl
	CQb2Qn+et1b16WDqSzmfsvtSnmErnfDl9fqXoIgOo5RiV5pG/fZFaRO/WBUqjqsWCBSW0IOqjbs
	FJJsOoneuF/sdGXEPSrMRxerwcNOtnzthwPFeYtiigN3LA/fmXwOpxhvpK2eTv8oWtmpX8y+i
X-Gm-Gg: AZFdTZfsvbj/qz/0PlOWjzPjDMAyYZQSs+jNRZNnz6P7bSBqMBaBPTjmT+/pad+Nwqx
	sFpOMLrO3zsN038Yk1XQugl/hIth69HKgtLJKcHwd3+fL2dqRb2n0oYpIAjrwvn5Qvt4cF9jMyg
	H5NjOzm6ufNm9isE4DHgWObBFWzzR7/IVK+c6umH4CktlTVDLmsxnVclyrhp/vivLnbKlcrNPjT
	Ln03rgZ7/5Srh8sUo2PbYzY3ciWxmlUJtyQLNx3TBO7v7qg8aYhbWFdGMgS4WPcPd7Pllpc3wPd
	Wnfhdd41PpxZeJFh/eYbk0DiqfF5o9prCEuEoOkzCtLkwWSMtpx+bRRzcGWB+9LpsyeYKVEQAJ5
	m4q9EGu5r2o27fNQGEqopp7l42wfZ05n3CwEdWxZ7mVrj1PnqtayiHrcttJTVoc1U/WA+qKoUPh
	68idg=
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr36237299eec.32.1796211138770;
        Wed, 02 Dec 2026 03:32:18 -0800 (PST)
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr36237268eec.32.1796211137897;
        Wed, 02 Dec 2026 03:32:17 -0800 (PST)
Received: from [10.218.14.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm106809161eec.20.2026.12.02.03.32.16
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:32:17 -0800 (PST)
Message-ID: <9da35759-23c4-48a9-a07f-8a3ee2657819@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:02:14 +0530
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
To: devicetree@vger.kernel.org
References: <20261124-qspi_qup_upstream-v2-0-cd69894107c8@oss.qualcomm.com>
 <20261124-qspi_qup_upstream-v2-1-cd69894107c8@oss.qualcomm.com>
Content-Language: en-US
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
In-Reply-To: <20261124-qspi_qup_upstream-v2-1-cd69894107c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX/dxyTtA88+Yf
 nupPILhYS29QLYy9aTiZzgiQI/dtK8m6gniXAx8LgGwBHnKhxq7vyuysZkVIxcAJZ2TZ5EnOSH6
 f/oEh18EpJzFMkHB77ToCKax0gVs/h0=
X-Proofpoint-ORIG-GUID: 4f8we3QpwFN5t-JEJ9yMtedtGza7EJWa
X-Proofpoint-GUID: 4f8we3QpwFN5t-JEJ9yMtedtGza7EJWa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXziNrSzsZTy7E
 ODFBT8gywZRmyapgoLj7cFZBIEB/YH1oFTQ0Vq8EGRTlD9UI4We6PqQtPxkUFLdQF3pH1Uk5nTB
 DkHUX55njoHqf1tHmzFlBW+zgPZfoRQNiQ1bmbud28bE31e8DhivPh5KK27ACOlxaonJ9cKtVm4
 DHvS+5YiFd9HMa1eabDolIyOqa90qgb/xHEBXX0ceiUC3tSAuhiCDyC+SNwnOjvkcwWF3mC5WVp
 rlrLlg0eBE7Z56uriYLWHoAFAIVflpwqkgkCdfsEGy7fGm6myanVwjiaLMRMucoyDdarY1fnSQp
 geT+9VJ2Lc0jKNq50dbNl7jYyp1CREQ67uMU+nSmM3Jhz+X7QkNo7bnCF9WcQKQ3HLy89hgal9p
 ykboJ2TlqDS8Do3uXok3hVuV7nvQM47rSdIcSA1padNSnFCky8X3A2hVuZotaNmbYKiQnPrc+2H
 XMc4NO3pqLjqNI/1pQg==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b1001c4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4LYWJAgqbZJvmS4VwYEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Hi Jyothi,

On 24-11-2026 17:45, Jyothi Kumar Seerapu wrote:
> The GENI SPI driver currently relies on the SPI core's default
> transfer_one_message() implementation. Adding Quad SPI (QSPI) support
> requires driver-managed message sequencing. In particular, GENI QSPI
> reads require combining a command/address TX phase and an RX data
> phase into a single hardware command.
>
> Add a driver-specific transfer_one_message() implementation, retaining
> spi_geni_transfer_one() as an internal helper for programming individual
> transfers. Handle completion, transfer delays, errors and DMA buffer
> synchronization at the message level.
>
> The custom message handler must also provide the GPIO chip-select
> sequencing and delays previously handled by the SPI core. Track the
> selected GPIO and its timing and polarity for device switching.
> Invalidate the cached selection during setup and preserve the software
> inactive delay for native chip-selects.
>
> Signed-off-by: Jyothi Kumar Seerapu <jyothi.seerapu@oss.qualcomm.com>
> ---
>   drivers/spi/spi-geni-qcom.c | 245 ++++++++++++++++++++++++++++++++++++++++----
>   1 file changed, 224 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
> index e239c4333055..0a15e75051d8 100644
> --- a/drivers/spi/spi-geni-qcom.c
> +++ b/drivers/spi/spi-geni-qcom.c
> @@ -6,6 +6,7 @@
>   #define CREATE_TRACE_POINTS
>   #include <trace/events/qcom_geni_spi.h>
>   
> +#include <linux/acpi.h>
>   #include <linux/clk.h>
>   #include <linux/dmaengine.h>
>   #include <linux/dma-mapping.h>
> @@ -15,6 +16,7 @@
>   #include <linux/io.h>
>   #include <linux/iopoll.h>
>   #include <linux/log2.h>
> +#include <linux/math64.h>
>   #include <linux/module.h>
>   #include <linux/panic_notifier.h>
>   #include <linux/platform_device.h>
> @@ -109,10 +111,14 @@ struct spi_geni_master {
>   	struct completion abort_done;
>   	struct completion tx_reset_done;
>   	struct completion rx_reset_done;
> +	struct completion xfer_done;
>   	unsigned int oversampling;
>   	spinlock_t lock;
>   	int irq;
> -	bool cs_flag;
> +	struct gpio_desc *cs_gpiod;
> +	struct spi_delay cs_hold;
> +	struct spi_delay cs_inactive;
> +	bool cs_inactive_level;
>   	bool abort_failed;
>   	struct dma_chan *tx;
>   	struct dma_chan *rx;
> @@ -406,23 +412,23 @@ spi_gsi_callback_result(void *cb, const struct dmaengine_result *result)
>   	struct spi_controller *spi = cb;
>   	struct spi_geni_master *mas = spi_controller_get_devdata(spi);
>   
> -	spi->cur_msg->status = -EIO;
> +	/*
> +	 * Record only failures. msg->status is finalized when the
> +	 * entire SPI message completes.
> +	 */
>   	if (result->result != DMA_TRANS_NOERROR) {
>   		dev_err(&spi->dev, "DMA txn failed: %d\n", result->result);
>   		trace_geni_se_regs(&mas->se);
> -		spi_finalize_current_transfer(spi);
> -		return;
> -	}
> -
> -	if (!result->residue) {
> -		spi->cur_msg->status = 0;
> +		spi->cur_msg->status = -EIO;
> +	} else if (!result->residue) {
>   		dev_dbg(&spi->dev, "DMA txn completed\n");
>   	} else {
>   		dev_err(&spi->dev, "DMA xfer has pending: %d\n", result->residue);
>   		trace_geni_se_regs(&mas->se);
> +		spi->cur_msg->status = -EIO;
>   	}
>   
> -	spi_finalize_current_transfer(spi);
> +	complete(&mas->xfer_done);
>   }
>   
>   static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas,
> @@ -516,7 +522,7 @@ static int setup_gsi_xfer(struct spi_transfer *xfer, struct spi_geni_master *mas
>   		dma_async_issue_pending(mas->rx);
>   
>   	dma_async_issue_pending(mas->tx);
> -	return 1;
> +	return 0;
>   }
>   
>   static u32 get_xfer_len_in_words(struct spi_transfer *xfer,
> @@ -939,18 +945,209 @@ static int spi_geni_transfer_one(struct spi_controller *spi,
>   
>   	if (mas->cur_xfer_mode == GENI_SE_FIFO || mas->cur_xfer_mode == GENI_SE_DMA) {
>   		ret = setup_se_xfer(xfer, mas, slv->mode, spi);
> -		/* SPI framework expects +ve ret code to wait for transfer complete */
> -		if (!ret) {
> -			if (spi->target)
> -				gpiod_set_value(mas->ready_gpio, 1);
> -			ret = 1;
> -		}
> +		if (!ret && spi->target)
> +			gpiod_set_value(mas->ready_gpio, 1);
>   
>   		return ret;
>   	}
> +
>   	return setup_gsi_xfer(xfer, mas, slv, spi);
>   }
>   
> +static int spi_geni_setup(struct spi_device *slv)
> +{
> +	struct spi_geni_master *mas = spi_controller_get_devdata(slv->controller);
> +
> +	/* The core deasserts CS after setup, possibly with a new polarity. */
> +	if (!(slv->mode & SPI_NO_CS) && mas->cs_gpiod == spi_get_csgpiod(slv, 0))
> +		mas->cs_gpiod = NULL;
> +
> +	return 0;
> +}
> +
> +static void spi_geni_set_cs(struct spi_device *spi_slv, bool enable)
Why can’t we export the SPI core API and use it directly, since the 
current implementation is almost duplicate code?
> +{
> +	struct gpio_desc *cs_gpiod = spi_get_csgpiod(spi_slv, 0);
> +	struct spi_geni_master *mas = spi_controller_get_devdata(spi_slv->controller);
> +	bool level = true;
> +
> +	if (spi_slv->mode & SPI_NO_CS)
> +		cs_gpiod = NULL;
> +
> +	/* Release a previously selected GPIO before switching devices. */
> +	if (mas->cs_gpiod && (!enable || mas->cs_gpiod != cs_gpiod)) {
> +		spi_delay_exec(&mas->cs_hold, NULL);
> +		gpiod_set_value_cansleep(mas->cs_gpiod, mas->cs_inactive_level);
> +		spi_delay_exec(&mas->cs_inactive, NULL);
> +		mas->cs_gpiod = NULL;
> +	}
> +
> +	/* Preserve the software inactive delay for hardware-controlled CS. */
> +	if (!cs_gpiod && !enable && !(spi_slv->mode & SPI_NO_CS))
> +		spi_delay_exec(&spi_slv->cs_inactive, NULL);
> +
> +	if (!enable || !cs_gpiod || mas->cs_gpiod == cs_gpiod)
> +		return;
> +
> +	/* DT polarity is handled by gpiolib; ACPI uses SPI_CS_HIGH. */
> +	if (is_acpi_device_node(dev_fwnode(&spi_slv->dev)) &&
> +	    !(spi_slv->mode & SPI_CS_HIGH))
> +		level = false;
> +
> +	gpiod_set_value_cansleep(cs_gpiod, level);
> +	spi_delay_exec(&spi_slv->cs_setup, NULL);
> +
> +	/* GPIOs belong to the controller; do not retain a spi_device pointer. */
> +	mas->cs_gpiod = cs_gpiod;
> +	mas->cs_hold = spi_slv->cs_hold;
> +	mas->cs_inactive = spi_slv->cs_inactive;
> +	mas->cs_inactive_level = !level;
> +}
> +
> +static void spi_geni_dma_sync(struct spi_controller *spi,
> +			      struct spi_transfer *xfer, bool for_device)
> +{
> +	/* The core maps buffers with DMA_ATTR_SKIP_CPU_SYNC. */
> +	if (for_device) {
> +		if (xfer->tx_sg_mapped)
> +			dma_sync_sgtable_for_device(spi->cur_tx_dma_dev,
> +						    &xfer->tx_sg, DMA_TO_DEVICE);
> +		if (xfer->rx_sg_mapped)
> +			dma_sync_sgtable_for_device(spi->cur_rx_dma_dev,
> +						    &xfer->rx_sg, DMA_FROM_DEVICE);
> +	} else {
> +		if (xfer->rx_sg_mapped)
> +			dma_sync_sgtable_for_cpu(spi->cur_rx_dma_dev,
> +						 &xfer->rx_sg, DMA_FROM_DEVICE);
> +		if (xfer->tx_sg_mapped)
> +			dma_sync_sgtable_for_cpu(spi->cur_tx_dma_dev,
> +						 &xfer->tx_sg, DMA_TO_DEVICE);
> +	}
> +}
> +
> +static int spi_geni_wait_for_xfer(struct spi_controller *spi,
> +				  const struct spi_transfer *xfer)

Same comment as above.


Thanks,

Praveen Talari

> +{
> +	struct spi_geni_master *mas = spi_controller_get_devdata(spi);
> +	u64 bits, ms;
> +
> +	if (spi_controller_is_target(spi)) {
> +		/* A target cannot predict when its peer will supply clocks. */
> +		if (wait_for_completion_interruptible(&mas->xfer_done)) {
> +			dev_dbg(mas->dev, "SPI transfer interrupted\n");
> +			return -EINTR;
> +		}
> +		return 0;
> +	}
> +
> +	bits = (u64)xfer->len * BITS_PER_BYTE;
> +	ms = div_u64(bits * MSEC_PER_SEC, xfer->speed_hz ?: 100000);
> +	ms = min_t(u64, ms * 2 + 200, UINT_MAX);
> +
> +	if (!wait_for_completion_timeout(&mas->xfer_done, msecs_to_jiffies(ms))) {
> +		dev_err(mas->dev, "Transfer timed out\n");
> +		return -ETIMEDOUT;
> +	}
> +
> +	return 0;
> +}
> +
> +static int spi_geni_transfer_one_message(struct spi_controller *spi,
> +					 struct spi_message *msg)
> +{
> +	struct spi_geni_master *mas = spi_controller_get_devdata(spi);
> +	struct spi_device *spi_slv = msg->spi;
> +	struct spi_transfer *xfer, *next_xfer;
> +	bool keep_cs = false;
> +	bool dma_synced = false;
> +	bool started = false;
> +	int ret = 0;
> +
> +	xfer = list_first_entry(&msg->transfers, struct spi_transfer, transfer_list);
> +	spi_geni_set_cs(spi_slv, !xfer->cs_off);
> +
> +	list_for_each_entry(xfer, &msg->transfers, transfer_list) {
> +		if ((xfer->tx_buf || xfer->rx_buf) && xfer->len) {
> +			reinit_completion(&mas->xfer_done);
> +
> +			/* Synchronize buffers only for DMA; the SE FIFO path uses CPU access. */
> +			dma_synced = mas->cur_xfer_mode == GENI_GPI_DMA ||
> +				     ((xfer->tx_sg.nents || xfer->rx_sg.nents) &&
> +				      xfer->tx_sg.nents <= 1 && xfer->rx_sg.nents <= 1);
> +			if (dma_synced)
> +				spi_geni_dma_sync(spi, xfer, true);
> +
> +			ret = spi_geni_transfer_one(spi, spi_slv, xfer);
> +			if (ret < 0) {
> +				dev_err(mas->dev, "Transfer failed: %d\n", ret);
> +				goto out_err;
> +			}
> +			started = true;
> +
> +			ret = spi_geni_wait_for_xfer(spi, xfer);
> +			if (ret)
> +				goto out_err;
> +
> +			/* DMA errors and target aborts are reported through msg->status. */
> +			if (msg->status != -EINPROGRESS) {
> +				ret = msg->status;
> +				goto out_err;
> +			}
> +			if (dma_synced) {
> +				spi_geni_dma_sync(spi, xfer, false);
> +				dma_synced = false;
> +			}
> +		} else if (xfer->len) {
> +			dev_err(&spi_slv->dev,
> +				"Bufferless transfer has length %u\n", xfer->len);
> +			ret = -EINVAL;
> +			goto out_err;
> +		}
> +
> +		msg->actual_length += xfer->len;
> +		ret = spi_transfer_delay_exec(xfer);
> +		if (ret)
> +			goto out_err;
> +
> +		next_xfer = list_is_last(&xfer->transfer_list, &msg->transfers) ?
> +			    NULL : list_next_entry(xfer, transfer_list);
> +		if (!next_xfer) {
> +			keep_cs = xfer->cs_change;
> +		} else if (xfer->cs_change) {
> +			if (!xfer->cs_off)
> +				spi_geni_set_cs(spi_slv, false);
> +
> +			spi_transfer_cs_change_delay_exec(msg, xfer);
> +
> +			if (!next_xfer->cs_off)
> +				spi_geni_set_cs(spi_slv, true);
> +		} else if (xfer->cs_off != next_xfer->cs_off) {
> +			spi_geni_set_cs(spi_slv, xfer->cs_off);
> +		}
> +	}
> +
> +out_err:
> +	if (!ret && msg->status != -EINPROGRESS)
> +		ret = msg->status;
> +
> +	if (ret && started)
> +		spi_geni_handle_err(spi, msg);
> +
> +	/* Return buffer ownership only after DMA has completed or been stopped. */
> +	if (dma_synced)
> +		spi_geni_dma_sync(spi, xfer, false);
> +
> +	if (ret || !keep_cs)
> +		spi_geni_set_cs(spi_slv, false);
> +
> +	if (msg->status == -EINPROGRESS)
> +		msg->status = ret;
> +
> +	spi_finalize_current_message(spi);
> +
> +	return ret;
> +}
> +
>   static irqreturn_t geni_spi_isr(int irq, void *data)
>   {
>   	struct spi_controller *spi = data;
> @@ -985,8 +1182,6 @@ static irqreturn_t geni_spi_isr(int irq, void *data)
>   
>   		if (m_irq & M_CMD_DONE_EN) {
>   			if (mas->cur_xfer) {
> -				spi_finalize_current_transfer(spi);
> -				mas->cur_xfer = NULL;
>   				/*
>   				 * If this happens, then a CMD_DONE came before all the
>   				 * Tx buffer bytes were sent out. This is unusual, log
> @@ -1011,6 +1206,9 @@ static irqreturn_t geni_spi_isr(int irq, void *data)
>   						mas->rx_rem_bytes, mas->cur_bits_per_word);
>   					trace_geni_se_regs(se);
>   				}
> +
> +				complete(&mas->xfer_done);
> +				mas->cur_xfer = NULL;
>   			} else {
>   				complete(&mas->cs_done);
>   			}
> @@ -1033,7 +1231,7 @@ static irqreturn_t geni_spi_isr(int irq, void *data)
>   		if (!mas->tx_rem_bytes && !mas->rx_rem_bytes && xfer) {
>   			if (spi->target)
>   				gpiod_set_value(mas->ready_gpio, 0);
> -			spi_finalize_current_transfer(spi);
> +			complete(&mas->xfer_done);
>   			mas->cur_xfer = NULL;
>   		}
>   	}
> @@ -1065,11 +1263,14 @@ static irqreturn_t geni_spi_isr(int irq, void *data)
>   
>   static int spi_geni_target_abort(struct spi_controller *spi)
>   {
> +	struct spi_geni_master *mas = spi_controller_get_devdata(spi);
> +
>   	if (!spi->cur_msg)
>   		return 0;
>   
> +	spi->cur_msg->status = -ECANCELED;
>   	handle_se_timeout(spi);
> -	spi_finalize_current_transfer(spi);
> +	complete(&mas->xfer_done);
>   
>   	return 0;
>   }
> @@ -1187,8 +1388,9 @@ static int spi_geni_probe(struct platform_device *pdev)
>   	spi->num_chipselect = 4;
>   	spi->max_speed_hz = 50000000;
>   	spi->max_dma_len = 0xffff0; /* 24 bits for tx/rx dma length */
> +	spi->setup = spi_geni_setup;
>   	spi->prepare_message = spi_geni_prepare_message;
> -	spi->transfer_one = spi_geni_transfer_one;
> +	spi->transfer_one_message = spi_geni_transfer_one_message;
>   	spi->can_dma = geni_can_dma;
>   	spi->dma_map_dev = dev->parent;
>   	spi->auto_runtime_pm = true;
> @@ -1200,6 +1402,7 @@ static int spi_geni_probe(struct platform_device *pdev)
>   	init_completion(&mas->abort_done);
>   	init_completion(&mas->tx_reset_done);
>   	init_completion(&mas->rx_reset_done);
> +	init_completion(&mas->xfer_done);
>   	spin_lock_init(&mas->lock);
>   
>   	if (spi->target) {
>
