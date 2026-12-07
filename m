Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683609;
	b=cq5P1+l0TNAm+DsPWr8CTB23vSrBdzxxPojkP/5H0KTwU2N5qnrwwTdwwuEbrAlC6P+V
	 yl4I2Qw2DnfR68RRawvrcZOn6ShUPhsKgOLhvC7HVn6/QRBVTOPXhOFwmkuL+H8TVn9GV
	 rRzfmGF7sMXOFpmnT1GEk/q1KPChuAZnooHXgyfkOKnT+qIAMLsP0myX8pIyEMaERcBX5
	 ppkySBW1PFMSdysVElGjXYlzszvUA48jgvQ9DLnu/9DylZcV3Vo0r61/1KxNeuxnE0SDw
	 /dah2uYEOmKxlefESbFkzmE53bumqVnUTKiLLk4UCv35Q4JVmYQ2CVUh4Eq6vSxlm9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683609;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OhBAXqMsALZlONMJL3usWUI7g8ARsDhH1UKNwALm4hM=;
	b=RLLzQspnzmZ/9WGAtMYH7puqishoI53iENzBFBuIxVHybT/oSAw0+7OvY6bojR4Y6Pjp
	 gr1QyqmEXMGZoj14Hb31ukyUq+m0PF4vzRckZJKZDVKYWVt2IN0bK81UrGP6xyt7teGSR
	 Q/2/90+NbDNNd9gMJWynsdFgz63xMZSwdWouvFr/zzhBafSISK1Xnk7t0PresmFZUCi+a
	 y/yrS3oIrUebO6KUODaOm26M1tXMIDpyELejF0ynZ70X1AGQ0tA4CvDLfi4x9irjeqzM6
	 bCKuX55RsvA9E+25gu51B96TjGzpmFPTyS5BSRQ0EFf2UmrIRc8AfhbpimmTAHa58ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9pLmVMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF05606A31D;
	Mon,  7 Dec 2026 22:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9pLmVMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8361F0093B;
	Mon,  7 Dec 2026 22:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683609;
	bh=OhBAXqMsALZlONMJL3usWUI7g8ARsDhH1UKNwALm4hM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e9pLmVMZHL2/MX1vg8wuDjWyGS3zi85tW8qhPHWFzQjzVR8cp1dq51F+nNPXsPVRk
	 RtA/fadwOU/hdCIX3aClrrUB+FvtQgnxTIvhtvkOhmhzBMZQ/9ARGHIujze3JwXMTy
	 6JG1Ax38iNrdmiahseDScPt4kb1SqPQ86jVQ4E9KOOgllf5MjK3BFmuFmIk9jFaThA
	 4/1FnJ25Fk43fQL8gLg6hZY5mJSs12Lb2Va3NQ3kWtHu/vVOFXhPpTeEH6lHcatyQ8
	 LYBpnHRhbTij4DgtJVTJwkto0PbSW+WeYPUrWxej9MC9lJg75/N7PjBnjoKC/gD81w
	 No/dHe61TsUhw==
Date: Mon, 7 Dec 2026 16:46:46 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Robert Marko <robimarko@gmail.com>
Cc: konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, agross@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, Ziyang Huang <hzyitc@outlook.com>
Subject: Re: [PATCH 2/3] soc: qcom: smp2p: kick WCSS after restart when
 requested
Message-ID: <axc2glhEoYMZeJUf@zenbook>
References: <20261126105722.188103-1-robimarko@gmail.com>
 <20261126105722.188103-2-robimarko@gmail.com>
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
In-Reply-To: <20261126105722.188103-2-robimarko@gmail.com>

On Thu, Nov 26, 2026 at 11:56:51AM +0100, Robert Marko wrote:
> From: Ziyang Huang <hzyitc@outlook.com>
> 
> IPQ8074 and IPQ6018 WCSS need another outbound kick after a remoteproc
> restart. On IPQ8074, ath11k starts WCSS, stops it for coldboot
> calibration, and then starts it again. The first start succeeds, but
> the second times out waiting for the SMP2P ready indication.
> 
> The first start gets an outbound kick from qcom_smp2p_probe(). The
> SMP2P driver remains bound across the restart, so this kick is not
> repeated. WCSS waits for another kick before raising its inbound
> slave-kernel ready bit.
> 
> When the SSR ACK feature is negotiated, qcom_smp2p_check_ssr()
> resets last_value to zero before inbound entries are processed. If
> slave-kernel is also zero, qcom_smp2p_notify_in() sees no change and
> skips it. Kick the peer before the unchanged-value check when an
> inbound entry is zero.
> 
> Limit this behavior to WCSS links with qcom,wcss-restart-kick. Other
> SMP2P links do not need a kick for a zero inbound value.
> 
> Signed-off-by: Ziyang Huang <hzyitc@outlook.com>
> Co-developed-by: Robert Marko <robimarko@gmail.com>
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  drivers/soc/qcom/smp2p.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/soc/qcom/smp2p.c b/drivers/soc/qcom/smp2p.c
> index cf06a49149be..bf11b7d450a4 100644
> --- a/drivers/soc/qcom/smp2p.c
> +++ b/drivers/soc/qcom/smp2p.c
> @@ -128,6 +128,7 @@ struct smp2p_entry {
>   * @ssr_ack_enabled: SMP2P_FEATURE_SSR_ACK feature is supported and was enabled
>   * @ssr_ack: current cached state of the local ack bit
>   * @negotiation_done: whether negotiating finished
> + * @wcss_restart_kick: kick WCSS when an inbound entry returns to zero
>   * @local_pid:	processor id of the inbound edge
>   * @remote_pid:	processor id of the outbound edge
>   * @ipc_regmap:	regmap for the outbound ipc
> @@ -151,6 +152,7 @@ struct qcom_smp2p {
>  	bool ssr_ack_enabled;
>  	bool ssr_ack;
>  	bool negotiation_done;
> +	bool wcss_restart_kick;
>  
>  	unsigned local_pid;
>  	unsigned remote_pid;
> @@ -341,6 +343,10 @@ static void qcom_smp2p_notify_in(struct qcom_smp2p *smp2p)
>  
>  		trace_smp2p_notify_in(entry, status, val);
>  
> +		/* Some WCSS firmware needs a kick after restarting. */
> +		if (smp2p->wcss_restart_kick && val == 0)
> +			qcom_smp2p_kick(smp2p);

Won't this kick the remote every time we find an entry with all 0s? Not
only after a restart?


I did merge another patch a few days back improving the restart flow,
please take a look to see if this is still needed.

> +
>  		/* No changes of this entry? */
>  		if (!status)
>  			continue;
> @@ -681,6 +687,8 @@ static int qcom_smp2p_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>  
>  	smp2p->dev = &pdev->dev;
> +	smp2p->wcss_restart_kick =
> +		of_property_read_bool(pdev->dev.of_node, "qcom,wcss-restart-kick");

I'd like to understand if this really is a IPQ-specific thing, or it
just manifest itself on IPQ. I'd prefer to avoid the added
condition/complexity if we can...

Regards,
Bjorn

>  	INIT_LIST_HEAD(&smp2p->inbound);
>  	INIT_LIST_HEAD(&smp2p->outbound);
>  
> -- 
> 2.56.1
> 
