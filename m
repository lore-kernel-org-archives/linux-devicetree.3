Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777907;
	b=wVqyhxpNGnIgBa3pAJvGTXpyYHB8vvC+PTJ/PquyTfis4AExBY5k++YVRjRoFn5+qv9b
	 GYV2fYjbOZdidLdAoivxOP+L9ybkuGtGflf7BD+6STjIrNP1oudIsUEq+EU07N+QFPD/b
	 Nz1DNsCA6DUbEwHhljTf7knv3tAKDhOjog+4rGbJVaigXwPZxcYWwU4+yapd15n8j8RbR
	 CHFcqoEImNEZuT0kEX450hw9ihYGzUBOu47o4Z6fLGRHEuGVlTzKRhefpNtdbFd5Lr5+O
	 NNGUciyVyxT6KG5+QHdqYAFcM0YCImopbdoob4STNi/sZJ53vcDkpJUYmvq5gKTIcxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777907;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=ctsKErUiZyMBA1Ya9nR0jKCszMs7oPWJG4gyc8QiJvtm2HxVljCDoYTD28tYA4L+1+Ll
	 mc90P+cMrSw7F+cv/79F9UC+ZPCStZcucJDN50gNBDaNpjlI2hUGSsEJeEPwovgsWc8XC
	 9dKzNz6rbwS+BDhVgd0FEcGh2vHE5JwD7wX+BSE0NKlqCWF1Ubo5SLf9BhYHOaqoq4Ook
	 6qgRNPfgS+Knm1Gj/Y2kIDs8BgeKGp4Z/pNaAkJE/ExpFjcrH8PpfURWeSB6WLXoo7ief
	 26xvPyvlHiFIE6K5ziUZBDWBEK7FqIvLYn0bsN48J8Xl53G+puY6rZwTDNtBOHHT5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HXXZwyi1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="KQPN/21X";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72212606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 04:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72212606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HXXZwyi1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KQPN/21X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798777905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=HXXZwyi14D4i4CsyV52ootqkiX4U64Akpfzm87H38AIzt9Ep08tpzVEAS13HVN/q7f0xRM
	pExibNzFTk9mXK5qgkqW3svkxuXIgWfKWrLKsZ41Z7Oyo1iScnbpSyLCG/h/tVLPy5q+Eb
	xKoFPeo9I+M7MRaMOLrUsae8Uxr2+KA=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-355-4XCAFFM6N7WAMYpPIyUcqQ-1; Fri, 1 Jan 2027 04:31:43 +0000
X-MC-Unique: 4XCAFFM6N7WAMYpPIyUcqQ-1
X-Mimecast-MFC-AGG-ID: 4XCAFFM6N7WAMYpPIyUcqQ_1798777903
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7779e3249so78773415ad.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 20:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798777902; x=1799382702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
        b=KQPN/21X+Ws5Y7sDXue7GDaX8mZ7PuO6cRFFV5u3HCG9cJGd89cf6idlaTbJ3JBYk7
         jA5ieN/ZfGpRjEufKEyCHIXNGuTyKAuRXuPtNHKNQtdj/gv/kuLkjTF3mbGC4PTE8Btj
         ASwPHgSo/bvRVRw9ZyTLFAI7XWOk/QL010VrQJ/AwPyw6Ld/F7bvWYjR1XfKD3g0p0Xx
         WP+caheExSOrw1cwBiXDcCcOu1kHf6d2IIfbYyY/kM3miyoFIzxkab/QRUfUPUiEzDYc
         Gh3k1gVjfwK1GegGOBz1KL9eExEcoVMIkxsVhyYZ5Pz/8Cd3Ykr6NdtqAJQucTR5ZWPo
         u8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777902; x=1799382702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
        b=flBG/6mbqI4wxaNjJnxdsyfvPTxE6CcdtY7IwIya+8aiQmZ0slX9nR7d5bc+XgLCCI
         ikW5+t54U0biezfau+G0mssnh2bDlDmL+q8Cv8n8w6EkffQEtkti50S/TiuXERsd8L9E
         FQQDaGq8KQOmG+Oz51e2MsKhlCKujDrKJ0spciD/T55QRNJM0l0Pra8HVonhnC2bRLxn
         TH8Bt6xfRs5MQmjxq8AwD1dT+EAX5z07xi71UMutKaBCDyF2kXqCX8FCytdxw+TtFMUM
         9VCmTBm3CIiR2hBM2KYSCQU/3OCQhvFr/b9Qkr515aV6h/lma1x3ltF4N25BL6ZMGb/2
         omuA==
X-Gm-Message-State: AB4q+uHREUv4IZS9yONqWw41WGeMXaZNZKBrgBpiOVA3llmUe90AAAeL
	TlDjyikUD/g7ofRibStcIRYaJjSezSCve+eDARqm3S8jopTRNtda4iADoXu+TMf5dvo+KR8eNEj
	gDArphxWYpXcdkVaMey1l6ax3D7D3wd/gEIXYRF1Q/vYpDGlzuzUYiCMZn76GIg4=
X-Gm-Gg: AZFdTZdmZaW1ECN3fk6zrhzzGecNHNT8avK7QJYNACt4ajONYeBRMCH6vK6MG4W7sbh
	24Cvy8mLSUmxCBpZqA2Y9FUCJzh2oeZOyjEoviCVjDesqrbqEUkuLkUcfXAkHuqYxB8TKRrs9cZ
	1UtLfOHb/1x868yxU5upjpmBkFFoUafZleNAkVk9ry0he36XiZvlM0IOKSyyXXyv2C6es9ImLsW
	DxIrRgAIQFXgLm6xf3wVQ4G3d7kFJMllU4s6VjInyOUvh/y0/NVmDRbLXef/OxFsvaP8oDCAmFT
	FZQGQahulHMSMmyT4dD/8ea0Ot0iPV343A2M1nHOt1/MUtv0h2kXX+EShI0AVeHcXu1X5fpL8Uh
	pnTxWGbVHOXNHZqx+GZ2YsZ0BeHgrV1GCXqgDtNMDoerkKCNS1UZgEp3QNgaF+dCXgPD8qgH9ST
	6pJc3JS0Qypr2fyC57EMUEBoj2a+joUJjpNsM0MLWFkzX3WP8Z0k3NAA==
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949400a91.5.1798777902321;
        Thu, 31 Dec 2026 20:31:42 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949380a91.5.1798777901815;
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm2931960a91.11.2026.12.31.20.31.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Message-ID: <d22cd967-3b61-48a2-a406-fe9a3a7e365f@redhat.com>
Date: Fri, 1 Jan 2027 10:01:30 +0530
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
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..0c7dd2e9dbb9 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
>  		if (!val || len != sizeof(phys_addr_t))
>  			continue;
>  
> -		if ((phys_addr_t)*val == target_phys) {
> +		if ((phys_addr_t)get_unaligned(val) == target_phys) {
This fix for the reader makes sense to me for old FDTs already in
memory, and AFAICT it's the only thing that can help there.

What I wasn't sure about - unless I'm misreading kho_add_subtree() -
is that the writer still creates that same 20-byte stride. So a new
kernel writing this layout to an old kernel that doesn't have the
reader fix would still hit the misaligned load on the old side, IIUC.

I know a producer-only fix can't help already-persisted state, but
FWIW keeping your consumer fix and also making the writer emit a
small dummy property in between (or otherwise ensure 8-byte alignment
for the second value) would give us coverage for new->old as well;
otherwise please note the limitation for updates.

If there's history for why we keep the layout as-is, please let me
know and I'm happy to drop this.

Thanks for the series.
>  			fdt_del_node(root_fdt, off);
>  			kho_debugfs_blob_remove(&kho_out.dbg, blob);
>  			break;
> @@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	if (!val || len != sizeof(*val))
>  		return -EINVAL;
>  
> -	*phys = (phys_addr_t)*val;
> +	*phys = (phys_addr_t)get_unaligned(val);
>  
>  	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
>  	if (!val || len != sizeof(*val)) {
> @@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	}
>  
>  	if (size)
> -		*size = (size_t)*val;
> +		*size = (size_t)get_unaligned(val);
>  
>  	return 0;
>  }

-- 
Regards,
Mukesh Pilaniya

