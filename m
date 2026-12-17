Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524362;
	b=CczUM5ReSfskT36SblrDPGQjRG34Pe2IaYy843lO4saC70x94VAeEugq9LIv9DtU3o2A
	 OyCZyGY8vv7ySPY6eqZgP6FhPwtgAAwPvhMK86ZjE5uMoFISqscTNWmgnji/IPR6b6l9L
	 TyE2/S7E8z0XS7IIcnl84neiPXNlgXzmBUyd4eJreXm90MoHQypQ8UTt7hMnp+aOxzQkO
	 KP/fVHtTFFmrt7cR49FKALaE39W3KVm1TdMiyycxMyoEkVLciEHMkWUtxwqsnIYsBM4Jz
	 Q3LoUB/VKGC+M2g4rC4BVSRGIBbWE0Lscswq8VQNL3ysazO8looZJ6Ps3aAoguLkeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
	b=l4Ph3ND5kJr8Qtx2GKZdEmHaTCkfNO1dXBjn7rEDfeF9LenjoHBOprJ1KOiDk8GTGbE3
	 o39NLCpfFRhmS+8nBzwpmQKeeL3DV58ojv92spiJqwE1f44PHT94Cxi//xxpzJs76ZzLz
	 sW3hlN7NYXzhR0c3U/wayH/nb0V7h6PzvLs4oXJiEkQrI3kRgCbIf9BzjdQZ75KluPK7U
	 eBIpvSYP/KDwMCCd9y6c0WtHmmnTHGf+VBwQgobgZ/92VngMry55cL0BoBH9NtQ9V3bTw
	 FOWeFMY9N8YKp9P5qi7EUBN+R088G/7vZz5Nu1JFBOou8ztLGs6xAuuEAxynL64OctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="bLh/60iy";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E756606A334
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E756606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bLh/60iy
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so379430a12.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797524362; x=1798129162; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
        b=bLh/60iyFdcgf5hTCT2SQnn+nnJW8c+aIhEFT6colbbY83eJPlyVVbBMfIYl59j0cp
         zuf4v2GLuk0i7hvVnGI2yybma1mVhMqzW8tWqLwr7juXagUpeBCM8zva8/LGZVdiLmBS
         0q+zoZ7gm3z2e/w0I5nYlWwBNciNshH1UbDpZnLPC2+srTmIr7aU/p+RxoTiGpAj2fnM
         pEeKMbuHsPzWGYqBi5DgPP82AydvjIPd2E8pJ6WLir/9SWr77jsetf+c8b6y5ahZ089y
         C8zVJV6c185yoYOcOhzY5YaqkdzY8FbdJ0ohiMI18cLUlrep6F+1lh4GzOoFqMNSKtNt
         AQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524362; x=1798129162;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yIVRabUb00XY9tt8jmUhcGpGCfk+0C4jMPBK7kPmWlM=;
        b=BFdQuXO1d7nhbnfeiVN6erqSaFS2HZRhdk8tbeYPd/o2FyUBOek7P86mFDdAu0BATu
         7u4HYVK1Q3j1+H5eVjeiNLUxYchI/LIEfSoXaqmnAT5PZtt1wIupQ/WziUft8CfyYEUJ
         RxwGD7QrVcEsYHQBP/4+SX9UC6/VXsxOYJre6I+9ZYzjrDsp2PwomwtU5/873o9gBgYc
         /3N7WDzjGWXz3qFh7zq62eKH8PeR6dBpa9xnhKER/vU/yMx8scEPb9rv8/vEFiqBKmg2
         qkWWrXP915+g826JOxlwUlkQ95wAPuVL3/X8Q3eq+hH89urLqIHIwLGm/j5Le7YJ4EvW
         q5Nw==
X-Forwarded-Encrypted: i=1; AL+hErHNmblBcR0cZqnlrnsryL6/EEltvll8RA/4bt59wfWLLhPH8IHHvntan2LNiRetzWRvTCJi4FSJev98@vger.kernel.org
X-Gm-Message-State: AB4q+uFiAKxxvCL6GRkLZRIiqslcvl9ljl2FsMi3dg4dI7EhcJh1CATR
	I93k9M27CpiUAGZq+nZ3pOmIIywM5Q7T6Srlqh4XC1GZKbF9BT7KX9iXvaT1VFf7Ah9uTkxnEjT
	otuQt
X-Gm-Gg: AZFdTZcIE8CSZzXFV9TJmzrqEwgskOBRJimYLi8eoBEREW7BtdYpnRpOY9PtX/VDC1g
	LUO/1JlX5yD1Np6cFneqpWGrnNusLFwUFN8wO4/FtBAmm0iPLT4WzxmMe2s4o0eq+4meTyKXrUA
	DqDiFDBJ8E3FZJTK0GEgebcpwyeRt0msgQtHINK/DdI08fSZlwSjQH11duwlihXH2spSdIaGvFB
	ItmNnnY1yCACtJQBo22DkWiBcqWrzN3I8Lzw/H1pS0yhx1WyZ9K5VZr5e5jzYWGDtTBvalNhjKc
	O05lc/LUpq2mxSwHzfvQFICFX72eJuoAT2T7O/lK90nTaAYSBSdpw18zdMz2EcPhVas7EV8BpO+
	k8mFjnZYnfrFtkR+WpsYZuLrwjqpCqiJ08JSwO++sL94fsZb9AjyEvxguhe2VeZXqMgPwMFKLce
	AweX7zfG3z86SXj5Bt5PWqMPw64qWcg7z4Fn6rfm9PVoQuQ7yyz/MW0ChmVCKOI0NBV8hFdimao
	PBhWO99oHzRFiQb7T42Yvl0QemDXOw47wuoBbmoQTdU1uQNmR/bSQo7f+AZY+AWZiKA6KtgdfbX
	gmLuqfTsOOCkcMgkXxicFQzQsykvkmCC4Y1XdjqQTZeJAM2z1Jwesg==
X-Received: by 2002:a05:6a20:3c9f:b0:41e:2dc:26b8 with SMTP id adf61e73a8af0-429e95895f0mr2834271637.40.1797524361586;
        Thu, 17 Dec 2026 08:19:21 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm6199294a12.10.2026.12.17.08.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:19:21 -0800 (PST)
Date: Thu, 17 Dec 2026 10:19:18 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
Message-ID: <ayQLhkO6dQMQJT60@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
 <ayFY1I0Ot4Bik0sC@p14s>
 <a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a7d22663-c96c-45b7-a78a-c24f6adbe818@foss.st.com>

On Wed, Dec 16, 2026 at 04:34:49PM +0100, Arnaud POULIQUEN wrote:
> Hello Mathieu,
> 
> On 12/15/26 16:12, Mathieu Poirier wrote:
> > Hi,
> > 
> > I spent a fair amount of time looking at this set.  My comments will be
> > scattered over several patches, starting with this one.
> 
> Thanks for the review! I know this series is complex and has a long history.
> 
> I also keep in mind that you may not have all the context in mind anymore,
> so
> please don’t hesitate to ask if you need a refresher on any of the previous
> discussions or specific points.For you information, as I consider it
> blocking the upstreaming of the
> STM32MP2 platform (i.e update of rproc_stm32.c), it has become one of my
> priorities. Please let me know if you estimate that this series has no
> chance
> of landing in a reasonable time frame. In that case, I would put it on hold
> and focus on STM32MP2 support (mode without remoteproc-tee), and then
> come back on this series.
> 

I am quite aware that I was not part of all the conversation around this set
(and forgotten some too).  As such, you will have to forgive me if you have to
repeat what has been agreed upon before.

From a structural perspective, I think this work is close to maturity.  I just
need to wrap my head around the other comments you provided.

> > 
> > On Fri, Dec 11, 2026 at 02:51:53PM +0100, Arnaud Pouliquen wrote:
> > > The release_fw operation allows releasing remote processor resources
> > > configured during rproc_parse_fw() and rproc_load_segments().
> > > For example, it can release carveouts mapped during these operations.
> > > 
> > > This operation is invoked in the following cases:
> > >   - When an error occurs during remote processor boot.
> > >   - When an error occurs during remote processor recovery start.
> > >   - After stopping the remote processor.
> > > 
> > > This operation is required for the remoteproc_tee implementation following
> > > a stop or upon encountering an error. Since the remoteproc image is loaded
> > > during resource table parsing, multiple failure scenarios may occur prior
> > > to remote processor startup, including issues with resource handling and
> > > carveout allocation.
> > > 
> > > Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> > > 
> > > ---
> > > 
> > > Updates from version 18:
> > > - Rewrite rproc_ops::release_fw documentation
> > > - Improve commit message
> > > 
> > > Updates from version 16:
> > > - Removed the rproc:load_fw() ops introduced in previous version.
> > > - Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
> > > ---
> > >   drivers/remoteproc/remoteproc_core.c     | 6 ++++++
> > >   drivers/remoteproc/remoteproc_internal.h | 6 ++++++
> > >   include/linux/remoteproc.h               | 5 +++++
> > >   3 files changed, 17 insertions(+)
> > > 
> > > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > > index 49ea577cae81..390d68470c7c 100644
> > > --- a/drivers/remoteproc/remoteproc_core.c
> > > +++ b/drivers/remoteproc/remoteproc_core.c
> > > @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
> > >   	/* boot the remote processor up again */
> > >   	ret = rproc_start(rproc, firmware_p);
> > > +	if (ret)
> > > +		rproc_release_fw(rproc);
> > >   	release_firmware(firmware_p);
> > 
> > Releasing the FW image on the secure side should be part of of
> > rproc_resource_cleanup() rather than peppered thoughout the code as it is
> > proposed here.
> 
> rproc_resource_cleanup() is not called by rproc_boot_recovery(). I still
> need
> to call it in this function if an error occurs. For the other cases, it
> should
> be covered by rproc_resource_cleanup().

There is a patch floating on the rproc-linux mailing list that calls
rproc_resource_cleanup() in rproc_boot_recovery() when rproc_start() fails.  I
wasn't too fond of it at first glance but I'm starting to change my mind with
the advent of your usecase.

> 
> Thanks,
> Arnaud
> 
> > 
> > > @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
> > >   		}
> > >   		ret = rproc_fw_boot(rproc, firmware_p);
> > > +		if (ret)
> > > +			rproc_release_fw(rproc);
> > >   		release_firmware(firmware_p);
> > >   	}
> > > @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
> > >   	rproc_disable_iommu(rproc);
> > > +	rproc_release_fw(rproc);
> > > +
> > >   	/* Free the copy of the resource table */
> > >   	kfree(rproc->cached_table);
> > >   	rproc->cached_table = NULL;
> > > diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
> > > index d587a3301811..fa6c43c72a4b 100644
> > > --- a/drivers/remoteproc/remoteproc_internal.h
> > > +++ b/drivers/remoteproc/remoteproc_internal.h
> > > @@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
> > >   	return val <= SIZE_MAX;
> > >   }
> > > +static inline void rproc_release_fw(struct rproc *rproc)
> > > +{
> > > +	if (rproc->ops->release_fw)
> > > +		rproc->ops->release_fw(rproc);
> > > +}
> > > +
> > >   #endif /* REMOTEPROC_INTERNAL_H */
> > > diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
> > > index 80488b6077e1..7ecb5754a678 100644
> > > --- a/include/linux/remoteproc.h
> > > +++ b/include/linux/remoteproc.h
> > > @@ -93,6 +93,10 @@ enum rsc_handling_status {
> > >    * @panic:	optional callback to react to system panic, core will delay
> > >    *		panic at least the returned number of milliseconds
> > >    * @coredump:	  collect firmware dump after the subsystem is shutdown
> > > + * @release_fw:	Optional function to release resources allocated during
> > > + *		parse_fw() or load() operations. This function is called after
> > > + *		stopping the remote processor or in case of an error during the
> > > + *		boot or recovery sequence.
> > >    */
> > >   struct rproc_ops {
> > >   	int (*prepare)(struct rproc *rproc);
> > > @@ -118,6 +122,7 @@ struct rproc_ops {
> > >   	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
> > >   	unsigned long (*panic)(struct rproc *rproc);
> > >   	void (*coredump)(struct rproc *rproc);
> > > +	void (*release_fw)(struct rproc *rproc);
> > >   };
> > >   /**
> > > 
> > > -- 
> > > 2.43.0
> > > 
> > 
> 
