Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417329;
	b=MwswH+B/Qb+e0hgk2Ehk3T+lgImg8rcKnsJ0tou66j7DQ9lUNNJDfiMulT9sJ7SqzLf4
	 pjBmbox9UN/5Fb5BwOmS2pRvpfcrGSxyJKaHHdBXJSflup/teVN/iHbH6dFUXRb/qoaDY
	 L/is25sH0wEtkLsJUfHG5y6n3+MskbiWV1ClfHxmFh/JHMt9OX31h7+EOXMGxxMgA44U/
	 E4HTllOSm5sqQ+lglCEnaGrOfoLSRoYeHZ6aZrNTMQtNhVORGK8E3feUI5uzQJxWxVirc
	 lb7SLWTcOtie+rnitQFpCTHIR7ctQzmPHlykAQH5Cv6lsZh4oAlxmuQ3+5ZwrH97IiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417329;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=16kBBg4G+nSImP0BnT73pyG2O/cMyEn9FMdU+dBnQQw=;
	b=CUvv3misFDynmeIA9mxhAla2sFgmAjw7lOlxQpSco82YI9OlVj5WynDlUAWVcSUVbmz5
	 2UagKJAF/bxaEE+hR302ARgPhUQslxq3IL8fbSVgcgv50YI3hDOTdmK+rUWgDzyL0qOMg
	 9xyD9dGLFmyWyyDi419vnLzrcCAer/MXU2VZqia+qQ40DaIM2TNp3Nx6PBHRBY7DLAA5P
	 FqbF+/jkQZJfN1RS3Hr+yUrtNlQeErx7LtP2hnShbJSxK+x/nye47vZ192Zk+gvkWGti3
	 udB7wBTaYryAYXNMjZMj+uIpEtqM9sEQGjFYr+i1L1eTlWJYtx/mlTOndQGmA+hb8XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.145
Received: from out28-145.mail.aliyun.com (out28-145.mail.aliyun.com [115.124.28.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1CC606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2651438|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.012889-0.000133709-0.986977;FP=13256098442417315344|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kPHDWVZ_1797417317;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPHDWVZ_1797417317 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:35:20 +0800
Message-ID: <53629829-d1ef-4957-8cbb-11c3e9f357e2@motor-comm.com>
Date: Wed, 16 Dec 2026 18:35:17 +0800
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
Subject: Re: [PATCH net-next v19 5/6] net: dsa: tag_yt922x: add support for
 Motorcomm YT922x tags
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-6-kyle.switch@motor-comm.com>
 <sashiko-outbox-272328@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-272328@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/16/26 14:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: dsa: tag_yt922x: yt922x_tag_xmit() wraps skb->priority >= 8
>    modulo 8
> --
>
> commit 9c5d4949613aae974c206280919d91cd749d40f8
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: tag_yt922x: add support for Motorcomm YT922x tags
>
> This commit adds a DSA tag driver for Motorcomm YT922x switches using
> the 8-byte ETH_P_YT921X tag format, and adds Kyle Switch as co-maintainer
> for the Motorcomm DSA driver.
>
>> diff --git a/net/dsa/tag_yt922x.c b/net/dsa/tag_yt922x.c
>> new file mode 100644
>> index 0000000000000..f4dd736cb7f54
>> --- /dev/null
>> +++ b/net/dsa/tag_yt922x.c
>> @@ -0,0 +1,128 @@
> [ ... ]
>
>> +#define YT922X_TAG_PRIO_M	GENMASK(12, 10)
>> +#define YT922X_TAG_PRIO_EN	BIT(13)
>> +#define  YT922X_TAG_PRIO(x)	(FIELD_PREP(YT922X_TAG_PRIO_M, (x)) | YT922X_TAG_PRIO_EN)
> [ ... ]
>
>> +static struct sk_buff *
>> +yt922x_tag_xmit(struct sk_buff *skb, struct net_device *netdev)
>> +{
>> +	unsigned long ports;
>> +	__be16 *tag;
>> +	u16 ctrl;
>> +
>> +	skb_push(skb, YT922X_TAG_LEN);
>> +	dsa_alloc_etype_header(skb, YT922X_TAG_LEN);
>> +	tag = dsa_etype_header_pos_tx(skb);
>> +
>> +	tag[0] = htons(ETH_P_YT921X);
>> +	ports = dsa_xmit_port_mask(skb, netdev);
>> +	/*To fill in the case where the port index is not 0 */
>> +	ctrl = YT922X_TAG_PRIO(skb->priority) | YT922X_TAG_FORCE_DST |
>> +	       YT922X_TAG_PORTS(ports >> 1);
> [Severity: Low]
> Can YT922X_TAG_PRIO(skb->priority) silently wrap skb->priority values >= 8
> modulo 8?
>
> YT922X_TAG_PRIO_M is 3 bits wide, so FIELD_PREP() masks skb->priority to
> its low 3 bits while unconditionally setting YT922X_TAG_PRIO_EN.  A
> privileged caller setting SO_PRIORITY to 8 encodes priority 0, demoting
> high-priority traffic to the lowest hardware queue.
>
> Mapping through netdev_get_prio_tc_map() when traffic classes are
> configured and clamping to 7 with min_t(), as lan9645x_xmit() does, would
> avoid the wrap.

Can  this version be left unmodified?

