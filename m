Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393155;
	b=aeC/OKyh69yG+7gD2Dbg8zQODLR0vBKXXQ/LO7xTabHyjVlP4nMD0T7aCo1MdtutJFsv
	 oYBDOdiJ5ROPV6FtLYoB3FhSeEtNWkmvy5IHD5nIXlyvOClbj+XUt7dH79zhJs3wU83yI
	 2T1aa1vRmmg+gMDnSM/edpP24Rtg0uDtnJu/r89TvhsXdTVr8atyPZiPDeAwTmFpryq/V
	 4QLcy7/nwvZRySajrIAdfH0hgxD1s2QIlr8axPbBQ5oOt9xjNh5XavgN6C/QBnNfT5tsw
	 eAz5bocMbqDyaG/Y8O7GhFzxrNJSugZrAicUsYQxZIcQdW5moYBKq5/89WhHeXey9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
	b=J+PmdJKHxClsHWbm99i4DhWZJnQDUjM0iy4cG79Kpu5XtcQYcBg4u6VMZ3hktojh4nN5
	 BPeVU434JDuVa0NL+eubQSVVIhfpUlNQqKzbUP05M2UD9nDlCT9DbmdcMN8XfMJmzkB0M
	 wrOl+D3ILzsRN3XViGVm0+hgQYRq9NAtABtFayeGb95oOP7T76stUvpfbSLuaTv2gMd44
	 UBD/g/LGkoR4uu08upKpyNXfiZmoVvERMdMMewoYP7BHHkya2pQoFBWyiWxw42pnBV7Yc
	 HGnnNpBwb7/dx8qbW3TCt2NrebisjF6RWCmkqLCdyd0y2lA6869K9tVVM+T0mKXRa7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJhwHr7Z;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE9D606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 17:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJhwHr7Z
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560a49573dfso23779881cf.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 09:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798393154; x=1798997954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
        b=ZJhwHr7Zzj/n766iJYzIGxWi+PMoT2ZUJ7Gc+uEYs3psVuxr9ty25f2kQlqD8P+Ca0
         Y9nkY4zvPcK9oPT/8QqUfRQF/pN4aeLB0dWnUJb4J0zmmx61GfjPkQlcWX8hj+x3w63/
         WIVNOPrsGkd2bEifsyQ/ULYS4xE4uAOEXC8Oq7eFYQg5/Y0rKMEVxiqV+fXOHQMNs5Sn
         P+XjV/q0Lx8f1NOQbW9xcVGEYHK7C9+DHSFfuZ7n581ToSw26FJUeFmpa0AplLlDUZ+G
         Gzx9ESaGQD1MzmwqTHpEs3gj6zLSCctlnjUppNeuMyYxiR3rJt90HTd37Z1Ja0gNC7sc
         S0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393154; x=1798997954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
        b=zT7+QWqNJiaJIGubYOUX4pndGNBHcLDtKx4a3VpB4Uy2ap0hJRcDFeU2Idtp2ftcpD
         /Vdgxn/O5YbBsLB1IIRpmue072/OQ+x3T1tQQ1JxVFfVkxyM+UGrjPnGWRBj0uDYFwps
         rjaK0MQa2y7xt6b99SXkgquEFiezZk1hcv2Z7TH1U+ljXibetus4hWJDwcn6l9FnIB8n
         qW2w8pTtSFdNC/RjTD0Pm22fGNyqJK0O+uTLF5k0lPzLiowECNEODNCWuwfqyDRzojaO
         0XomVvFJufCH97hKUU8DiNSgYYzvzFkwAKKNUt3Aonc8bLvIAmftJs9NxnU27HageAGl
         ps4w==
X-Forwarded-Encrypted: i=1; AL+hErHWLTJ5O4cWKySlBq2LJF86rxNoeLd+R3KN7yJF16k7ZnDxWjfhwYdzrwni6dFZyA6P69y4Qs7yxdLE@vger.kernel.org
X-Gm-Message-State: AB4q+uGgAyy3c63LmBYYihkE9jHlcMamWW+qUQc7IHQisWBn4ykO8ro9
	eIgr3fcfOLQBrRkHXEIRy/U30nvvswDya1VXlA6LyQGzokOhkrL0dYJN
X-Gm-Gg: AZFdTZdQ9inH9u1c7SlSdtp2UduZV3Q1R4R5m2cUARcKbsW9Ij+PDbtf8CZgKRbUOBZ
	jDQXzJEDYVbCBJysrBB/FqNPZKJI6NC9tJIjETdnEJHdB83RNKKJFvG6ZU7Fmao7d/SlosBqDzb
	J01LVDId6gswurBWty2NTUML/vSdSZ80RinrhJPRQWreiyPfD1plkDHjE1cSCqXnA9YQRqj61Tg
	p+dQi7ThW2slQ91MIQANeDti7lfnUtMlQkNQ1xK+R68nSBSroqRZIJLTqf18RE0eg0clJRwwxRZ
	xV/O9eX4CO59M7TT8vjD68Equ6woRLggiYzJhD5iV3kTQV6ExDGDclaj+JVogcLZg/xpvHm3WGV
	yaNGdi9OvLznHtzcCoqvd+jzmNod+WxxbFum4p5QW8vwVSQfhX0Wbcfw5Y52lkVfvty7imS/cr2
	FTGo1jgFz+KH98X7OWtakPBUZVOhBH+sstIb4QgrYC3CHafYIHu/ZCoeQyRnHaOMkwxu3QZgpKY
	qwfBsP2OSu3wtGlMpOdrUas2tfdwzOVCfYu9ixVQhNQZ+Mk5/Kyg/TYF4HYITJmbk3D9cVTvn+7
	5TGEP8URi5UXloXzis3hz4COQzIf+doWRS8NtjFwv9UqqqCHTUPACG6zcscIze5OOdngFPcIYch
	UXbeMgJdwMJ2UfWni9kYvAjAtJY5bFRIDHcVUuVftTt9ca2ijh24=
X-Received: by 2002:a05:622a:3c7:b0:560:6fd1:f75d with SMTP id d75a77b69052e-5608f3d460fmr319619661cf.8.1798393154041;
        Sun, 27 Dec 2026 09:39:14 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm177494681cf.10.2026.12.27.09.39.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 09:39:12 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: sashiko-bot@kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 1/2] sysfs: add private binary files
Date: Sun, 27 Dec 2026 12:39:10 -0500
Message-ID: <20261227173910.20703-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-289622@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com> <20261227145312.71222-2-zhangfeionline@gmail.com> <sashiko-outbox-289622@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Will sharing a single static lock_class_key in sysfs_create_priv_bin_file()
> cause false lockdep warnings across unrelated callers?

Not with the one user that there is, but yes once there is a second
one. v2 will have the key in struct sysfs_priv_bin_ops, so that every
user has its own class:

	struct sysfs_priv_bin_ops {
		ssize_t (*read)(struct kobject *kobj, void *priv, char *buf,
				loff_t off, size_t count);
		struct lock_class_key key;
	};

> [Severity: Low]
> The @read kernel-doc says it is called like &bin_attribute.read "with the
> object in place of the attribute", which contradicts the signature.

Right, it is @priv that takes the place of the attribute, and there is
no file. Will be fixed in v2 as well.

Thanks,
Pengfei
