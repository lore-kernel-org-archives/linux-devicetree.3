Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135395;
	b=hQUrXhYtpeXETaQU8aWHM1lPMHWE1AN2fb3cLTWWD29H2uW1BoUjhLK2WFkk9nhLkd+g
	 PGZ8iy4J9jrYMEBpnjfMvDh32/FGNam85QMQ7Lr3beC1Tu0xR053HqN7fEtSClbTS/YR9
	 ADfI4itkXEfqrE5aCDg3p1quven8yADNTtHk9btW55eNNGX7WTyCyPgkdwg3/17G8Kne9
	 qtcP2u6GHgVOTdhkTsbZhW3fl1/7PmX1EJorJC6J9UuaiS61kBXCodMW8X9tH7eFn1C3e
	 JjzVNz0FDZXXVSDjeY0GviWDRmCqVWj5iZ/NNKZv2k/8XP0VGWQWV38ITpR4bY+1TQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135395;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=5FMJ9H/PqcPtSeLHe1JIJBtklfPMSZgIRH4lm4XgmZk=;
	b=fg1heu0HZAbbMyzoUpVEena8C3LnYxxNrE9qm+NvBz1lvgBT7RYGMGSG87nx9RPsQA9i
	 71FELXwk6ssaVkYmVtIIzEJdK3COvXt1X+vmeZo0IqqJX8TYOKjZyBxLNOgVB613qTZKn
	 bw55mMK2jrgNDZAmKKGWknwH25+/Z9hDzykEOgExad1g0dzuCCHNyBcDBPoe+Y3YQW+PM
	 2E6co/QdD0N+d2S9GS+IPQxW7S7vLArwMaTg/P/JDmSsl971LhAD4QiUgoQlMxSed5DRx
	 pSSDC8VvMGtGdC5GH3OXUtKX12olYx99bhisKLBSYcAhBCKHAjaEsNehqmtO14inTMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V8r3R30j;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YGCld4qH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3G1aczC+;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7uOOhA91;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78F6606A322;
	Tue,  1 Dec 2026 14:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V8r3R30j;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YGCld4qH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3G1aczC+;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7uOOhA91
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D471E1F766;
	Tue,  1 Dec 2026 14:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135393;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5FMJ9H/PqcPtSeLHe1JIJBtklfPMSZgIRH4lm4XgmZk=;
	b=V8r3R30j+0yLQBrmbvbAOYdCnXITIh+snXxzQuVg/oWszR0bDHGZ13yiFglNJ9nXoFSjEP
	QlJItEGzSeztpfp4j6PBbFQzihms+/zkr5FiQrdOB1LJ7wQ11lwY6LntQoE4ILrzjrJ+dc
	s89CPT7S1/vyMWbnnL9Zp+CF7GQ6HAM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135393;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5FMJ9H/PqcPtSeLHe1JIJBtklfPMSZgIRH4lm4XgmZk=;
	b=YGCld4qHmIkQL+PXtmFsuzh0YlzOZ/oGwmtTw82OlRKTZzvvCDF08y1HeDawNRWyXKmUWc
	SQaSp/I4IUXncnAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135391;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5FMJ9H/PqcPtSeLHe1JIJBtklfPMSZgIRH4lm4XgmZk=;
	b=3G1aczC+ZZ1PqKtnXuQMD9t8juP+OI3o1+xAYKwNGyzdebdY/GOEJ5Es3NNVxqMk+TLuT7
	LOn1w5vn8T5FmFyc4lvYKD3cQco8/37PqJvQqofdStgiWQeIiZY4Z5z7eYtpXcsnXANvWo
	dOTGOOMJjw8APNTQkDQnR0nmOpVsnzE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135391;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5FMJ9H/PqcPtSeLHe1JIJBtklfPMSZgIRH4lm4XgmZk=;
	b=7uOOhA91oeFoz5Sxnnf1cH+qKD7xu7sc0fIdBAmq9E5+Id3c9+0yKV4U4HmpurW/qZ3nI3
	LnZK0BT1cIjddLBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7F631134E9;
	Tue,  1 Dec 2026 14:29:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Gn3jDt/ZDmsxTwAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Tue, 01 Dec 2026 14:29:51 +0000
Date: Tue, 1 Dec 2026 15:29:49 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: qcom: Mention also SM7225
Message-ID: <20261201142949.GA70456@pevik>
Reply-To: Petr Vorel <pvorel@suse.cz>
References: <20261201140746.69096-1-pvorel@suse.cz>
 <DN9GHT5KJS0R.D0WUTECZH2Z7@fairphone.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DN9GHT5KJS0R.D0WUTECZH2Z7@fairphone.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	HAS_REPLYTO(0.30)[pvorel@suse.cz];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,kernel.org,gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MISSING_XM_UA(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[devicetree.org:url,imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:replyto];
	TAGGED_RCPT(0.00)[dt];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -11.00

Hi Luca,

> Hi Petr,

> On Tue Dec 1, 2026 at 3:07 PM CET, Petr Vorel wrote:
> > SM6350 GCC clock bindings are used also for SM7225. Document that.

> SM6350 and SM7225 are both the Bitra SoC, just two slight variations of
> it (clock rates mostly/only?).

First I thought there is nothing to update because SM7225 does not have it's own
compatible and header / C clock source, but then I noted at least one yaml file
doing this: qcom,gcc-sm6115.yaml (SM6115 and SM4250).

> In my opinion, there's no need for this, but I let the dt maintainers
> comment.

Sure, up to them.

> But in any case, this is not the only "sm6350" dt-bindings file:

> Documentation/devicetree/bindings/clock/qcom,dispcc-sm6350.yaml
> Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> Documentation/devicetree/bindings/clock/qcom,sm6350-camcc.yaml
> Documentation/devicetree/bindings/display/msm/qcom,sm6350-mdss.yaml
> Documentation/devicetree/bindings/interconnect/qcom,sm6350-rpmh.yaml
> Documentation/devicetree/bindings/media/qcom,sm6350-camss.yaml
> Documentation/devicetree/bindings/pinctrl/qcom,sm6350-lpass-lpi-pinctrl.yaml
> Documentation/devicetree/bindings/pinctrl/qcom,sm6350-tlmm.yaml
> Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml

SM6115 is mentioned only for gcc (qcom,gcc-sm6115.yaml), not for other
subsystems.

I've already sent v2 due missing it in the description. If really useful, sure I
can add it to other yaml files.

Kind regards,
Petr

> Regards
> Luca


> > Follow-up: 134283324d404 ("arm64: dts: qcom: Add SM7225 device tree")
> > Signed-off-by: Petr Vorel <pvorel@suse.cz>
> > ---
> >  Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)

> > diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> > index 098a108b81234..faf41a1fcab65 100644
> > --- a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> > +++ b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
> > @@ -4,7 +4,7 @@
> >  $id: http://devicetree.org/schemas/clock/qcom,gcc-sm6350.yaml#
> >  $schema: http://devicetree.org/meta-schemas/core.yaml#

> > -title: Qualcomm Global Clock & Reset Controller on SM6350
> > +title: Qualcomm Global Clock & Reset Controller on SM6350 and SM7225

> >  maintainers:
> >    - Konrad Dybcio <konradybcio@kernel.org>


